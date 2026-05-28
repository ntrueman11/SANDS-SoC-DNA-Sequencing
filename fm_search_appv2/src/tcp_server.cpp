#include "tcp_server.hpp"
#include "platform_config.hpp"
#include <cstring>

extern "C" {
#include "xparameters.h"
#include "xil_cache.h"
#include "xil_printf.h"

#include "lwip/init.h"
#include "lwip/ip_addr.h"
#include "lwip/tcp.h"
#include "netif/xadapter.h"
}


int TcpServer::s_serverStarted = 0;
char TcpServer::s_rxBuffer[RX_BUFFER_SIZE] = {0};
volatile std::uint32_t TcpServer::s_rxLength = 0;
volatile int TcpServer::s_rxReady = 0;

struct netif TcpServer::s_serverNetif;
struct netif* TcpServer::s_netifPtr = &TcpServer::s_serverNetif;
struct tcp_pcb* TcpServer::s_serverPcb = nullptr;
struct tcp_pcb* TcpServer::s_clientPcb = nullptr;
err_t acceptCallback(void* arg, struct tcp_pcb* newpcb, err_t err);
err_t recvCallback(void* arg, struct tcp_pcb* tpcb, struct pbuf* p, err_t err);

TcpServer::TcpServer() = default;

int TcpServer::start()
{
    ip_addr_t ipaddr, netmask, gw;
    err_t err;

    if (s_serverStarted) {
        return 0;
    }

    Xil_ICacheEnable();
    Xil_DCacheEnable();

    xil_printf("\r\n--- TCP Server Starting ---\r\n");

    lwip_init();

    IP4_ADDR(&ipaddr,  IP_ADDR0,      IP_ADDR1,      IP_ADDR2,      IP_ADDR3);
    IP4_ADDR(&netmask, NETMASK_ADDR0, NETMASK_ADDR1, NETMASK_ADDR2, NETMASK_ADDR3);
    IP4_ADDR(&gw,      GW_ADDR0,      GW_ADDR1,      GW_ADDR2,      GW_ADDR3);

    if (!xemac_add(s_netifPtr, &ipaddr, &netmask, &gw, nullptr, XPAR_XEMACPS_0_BASEADDR)) {
        xil_printf("ERROR: xemac_add failed\r\n");
        return -1;
    }

    netif_set_default(s_netifPtr);
    netif_set_up(s_netifPtr);

    xil_printf("Board IP: %d.%d.%d.%d\r\n",
               ip4_addr1(&ipaddr), ip4_addr2(&ipaddr),
               ip4_addr3(&ipaddr), ip4_addr4(&ipaddr));

    s_serverPcb = tcp_new();
    if (s_serverPcb == nullptr) {
        xil_printf("ERROR: tcp_new failed\r\n");
        return -1;
    }

    err = tcp_bind(s_serverPcb, IP_ADDR_ANY, TCP_SERVER_PORT);
    if (err != ERR_OK) {
        xil_printf("ERROR: tcp_bind failed (%d)\r\n", err);
        tcp_close(s_serverPcb);
        s_serverPcb = nullptr;
        return -1;
    }

    s_serverPcb = tcp_listen(s_serverPcb);
    if (s_serverPcb == nullptr) {
        xil_printf("ERROR: tcp_listen failed\r\n");
        return -1;
    }

    tcp_accept(s_serverPcb, TcpServer::acceptCallback);

    s_rxReady = 0;
    s_rxLength = 0;
    s_serverStarted = 1;

    xil_printf("TCP server listening on port %d\r\n", TCP_SERVER_PORT);

    return 0;
}

int TcpServer::getMessage(char* buffer, std::uint32_t bufferLen)
{
    std::uint32_t copyLen;

    if (!s_serverStarted || buffer == nullptr || bufferLen == 0) {
        return -1;
    }

    pollInternal();

    if (!s_rxReady) {
        return 0;
    }

    copyLen = s_rxLength;
    if (copyLen >= bufferLen) {
        copyLen = bufferLen - 1;
    }

    std::memcpy(buffer, s_rxBuffer, copyLen);
    buffer[copyLen] = '\0';

    s_rxReady = 0;
    s_rxLength = 0;

    return static_cast<int>(copyLen);
}

int TcpServer::sendMessage(const char* message)
{
    err_t err;
    std::uint32_t len;

    if (!s_serverStarted || s_clientPcb == nullptr || message == nullptr) {
        return -1;
    }

    len = static_cast<std::uint32_t>(std::strlen(message));

    err = tcp_write(s_clientPcb, message, len, TCP_WRITE_FLAG_COPY);
    if (err != ERR_OK) {
        xil_printf("ERROR: tcp_write failed (%d)\r\n", err);
        return -1;
    }

    err = tcp_output(s_clientPcb);
    if (err != ERR_OK) {
        xil_printf("ERROR: tcp_output failed (%d)\r\n", err);
        return -1;
    }

    return 0;
}

void TcpServer::close()
{
    if (s_clientPcb != nullptr) {
        tcp_close(s_clientPcb);
        s_clientPcb = nullptr;
    }

    if (s_serverPcb != nullptr) {
        tcp_close(s_serverPcb);
        s_serverPcb = nullptr;
    }

    s_rxReady = 0;
    s_rxLength = 0;
    s_serverStarted = 0;

    Xil_DCacheDisable();
    Xil_ICacheDisable();
}

void TcpServer::pollInternal()
{
    xemacif_input(s_netifPtr);
}

err_t TcpServer::acceptCallback(void* arg, struct tcp_pcb* newpcb, err_t err)
{
    LWIP_UNUSED_ARG(arg);
    LWIP_UNUSED_ARG(err);

    s_clientPcb = newpcb;
    tcp_recv(s_clientPcb, TcpServer::recvCallback);

    xil_printf("Client connected\r\n");
    return ERR_OK;
}

err_t TcpServer::recvCallback(void* arg, struct tcp_pcb* tpcb, struct pbuf* p, err_t err)
{
    std::uint32_t totalLen;

    LWIP_UNUSED_ARG(arg);

    if (err != ERR_OK || p == nullptr) {
        xil_printf("Client disconnected\r\n");

        if (p != nullptr) {
            pbuf_free(p);
        }

        s_clientPcb = nullptr;
        return ERR_OK;
    }

    totalLen = p->tot_len;
    if (totalLen >= RX_BUFFER_SIZE) {
        totalLen = RX_BUFFER_SIZE - 1;
    }

    pbuf_copy_partial(p, s_rxBuffer, totalLen, 0);
    s_rxBuffer[totalLen] = '\0';
    s_rxLength = totalLen;
    s_rxReady = 1;

    tcp_recved(tpcb, p->tot_len);
    pbuf_free(p);

    return ERR_OK;
}