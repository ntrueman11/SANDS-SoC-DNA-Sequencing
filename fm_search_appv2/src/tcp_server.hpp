#ifndef TCP_SERVER_HPP
#define TCP_SERVER_HPP

#include <cstdint>

extern "C" {
    #include "lwip/tcp.h"
    #include "netif/xadapter.h"
}

class TcpServer {
public:
    TcpServer();

    int start();
    int getMessage(char* buffer, std::uint32_t bufferLen);
    int sendMessage(const char* message);
    void close();

private:
    static constexpr std::uint32_t RX_BUFFER_SIZE = 1024;

    static int s_serverStarted;
    static char s_rxBuffer[RX_BUFFER_SIZE];
    static volatile std::uint32_t s_rxLength;
    static volatile int s_rxReady;

    static struct netif s_serverNetif;
    static struct netif* s_netifPtr;
    static struct tcp_pcb* s_serverPcb;
    static struct tcp_pcb* s_clientPcb;

    static void pollInternal();

    static err_t acceptCallback(void* arg, struct tcp_pcb* newpcb, err_t err);
    static err_t recvCallback(void* arg, struct tcp_pcb* tpcb, struct pbuf* p, err_t err);
};

#endif