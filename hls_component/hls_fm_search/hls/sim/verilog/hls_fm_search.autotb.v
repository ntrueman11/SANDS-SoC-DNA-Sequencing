// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2025.1 (64-bit)
// Tool Version Limit: 2025.05
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2025 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
`timescale 1ns/1ps


`define AUTOTB_DUT      hls_fm_search
`define AUTOTB_DUT_INST AESL_inst_hls_fm_search
`define AUTOTB_TOP      apatb_hls_fm_search_top
`define AUTOTB_LAT_RESULT_FILE "hls_fm_search.result.lat.rb"
`define AUTOTB_PER_RESULT_TRANS_FILE "hls_fm_search.performance.result.transaction.xml"
`define AUTOTB_TOP_INST AESL_inst_apatb_hls_fm_search_top
`define AUTOTB_MAX_ALLOW_LATENCY  15000000
`define AUTOTB_CLOCK_PERIOD_DIV2 5.00

`define AESL_DEPTH_gmem_idx 1
`define AESL_DEPTH_gmem_pat 1
`define AESL_DEPTH_idx_data 1
`define AESL_DEPTH_pattern 1
`define AESL_DEPTH_pattern_len 1
`define AUTOTB_TVIN_gmem_idx  "../tv/cdatafile/c.hls_fm_search.autotvin_gmem_idx.dat"
`define AUTOTB_TVIN_gmem_pat  "../tv/cdatafile/c.hls_fm_search.autotvin_gmem_pat.dat"
`define AUTOTB_TVIN_idx_data  "../tv/cdatafile/c.hls_fm_search.autotvin_idx_data.dat"
`define AUTOTB_TVIN_pattern  "../tv/cdatafile/c.hls_fm_search.autotvin_pattern.dat"
`define AUTOTB_TVIN_pattern_len  "../tv/cdatafile/c.hls_fm_search.autotvin_pattern_len.dat"
`define AUTOTB_TVIN_gmem_idx_out_wrapc  "../tv/rtldatafile/rtl.hls_fm_search.autotvin_gmem_idx.dat"
`define AUTOTB_TVIN_gmem_pat_out_wrapc  "../tv/rtldatafile/rtl.hls_fm_search.autotvin_gmem_pat.dat"
`define AUTOTB_TVIN_idx_data_out_wrapc  "../tv/rtldatafile/rtl.hls_fm_search.autotvin_idx_data.dat"
`define AUTOTB_TVIN_pattern_out_wrapc  "../tv/rtldatafile/rtl.hls_fm_search.autotvin_pattern.dat"
`define AUTOTB_TVIN_pattern_len_out_wrapc  "../tv/rtldatafile/rtl.hls_fm_search.autotvin_pattern_len.dat"
`define AUTOTB_TVOUT_ap_return  "../tv/cdatafile/c.hls_fm_search.autotvout_ap_return.dat"
`define AUTOTB_TVOUT_ap_return_out_wrapc  "../tv/rtldatafile/rtl.hls_fm_search.autotvout_ap_return.dat"
module `AUTOTB_TOP;

parameter AUTOTB_TRANSACTION_NUM = 1;
parameter PROGRESS_TIMEOUT = 10000000;
parameter LATENCY_ESTIMATION = -1;
parameter LENGTH_ap_return = 1;
parameter LENGTH_gmem_idx = 250000006;
parameter LENGTH_gmem_pat = 128;
parameter LENGTH_idx_data = 1;
parameter LENGTH_pattern = 1;
parameter LENGTH_pattern_len = 1;

reg AESL_clock;
reg rst;
reg dut_rst;
reg start;
reg ce;
reg tb_continue;
wire AESL_start;
wire AESL_reset;
wire AESL_ce;
wire AESL_ready;
wire AESL_idle;
wire AESL_continue;
wire AESL_done;
reg AESL_done_delay = 0;
reg AESL_done_delay2 = 0;
reg AESL_ready_delay = 0;
wire ready;
wire ready_wire;
wire [5 : 0] control_AWADDR;
wire  control_AWVALID;
wire  control_AWREADY;
wire  control_WVALID;
wire  control_WREADY;
wire [31 : 0] control_WDATA;
wire [3 : 0] control_WSTRB;
wire [5 : 0] control_ARADDR;
wire  control_ARVALID;
wire  control_ARREADY;
wire  control_RVALID;
wire  control_RREADY;
wire [31 : 0] control_RDATA;
wire [1 : 0] control_RRESP;
wire  control_BVALID;
wire  control_BREADY;
wire [1 : 0] control_BRESP;
wire  control_INTERRUPT;
wire  gmem_idx_AWVALID;
wire  gmem_idx_AWREADY;
wire [63 : 0] gmem_idx_AWADDR;
wire [0 : 0] gmem_idx_AWID;
wire [7 : 0] gmem_idx_AWLEN;
wire [2 : 0] gmem_idx_AWSIZE;
wire [1 : 0] gmem_idx_AWBURST;
wire [1 : 0] gmem_idx_AWLOCK;
wire [3 : 0] gmem_idx_AWCACHE;
wire [2 : 0] gmem_idx_AWPROT;
wire [3 : 0] gmem_idx_AWQOS;
wire [3 : 0] gmem_idx_AWREGION;
wire [0 : 0] gmem_idx_AWUSER;
wire  gmem_idx_WVALID;
wire  gmem_idx_WREADY;
wire [31 : 0] gmem_idx_WDATA;
wire [3 : 0] gmem_idx_WSTRB;
wire  gmem_idx_WLAST;
wire [0 : 0] gmem_idx_WID;
wire [0 : 0] gmem_idx_WUSER;
wire  gmem_idx_ARVALID;
wire  gmem_idx_ARREADY;
wire [63 : 0] gmem_idx_ARADDR;
wire [0 : 0] gmem_idx_ARID;
wire [7 : 0] gmem_idx_ARLEN;
wire [2 : 0] gmem_idx_ARSIZE;
wire [1 : 0] gmem_idx_ARBURST;
wire [1 : 0] gmem_idx_ARLOCK;
wire [3 : 0] gmem_idx_ARCACHE;
wire [2 : 0] gmem_idx_ARPROT;
wire [3 : 0] gmem_idx_ARQOS;
wire [3 : 0] gmem_idx_ARREGION;
wire [0 : 0] gmem_idx_ARUSER;
wire  gmem_idx_RVALID;
wire  gmem_idx_RREADY;
wire [31 : 0] gmem_idx_RDATA;
wire  gmem_idx_RLAST;
wire [0 : 0] gmem_idx_RID;
wire [0 : 0] gmem_idx_RUSER;
wire [1 : 0] gmem_idx_RRESP;
wire  gmem_idx_BVALID;
wire  gmem_idx_BREADY;
wire [1 : 0] gmem_idx_BRESP;
wire [0 : 0] gmem_idx_BID;
wire [0 : 0] gmem_idx_BUSER;
wire  gmem_pat_AWVALID;
wire  gmem_pat_AWREADY;
wire [63 : 0] gmem_pat_AWADDR;
wire [0 : 0] gmem_pat_AWID;
wire [7 : 0] gmem_pat_AWLEN;
wire [2 : 0] gmem_pat_AWSIZE;
wire [1 : 0] gmem_pat_AWBURST;
wire [1 : 0] gmem_pat_AWLOCK;
wire [3 : 0] gmem_pat_AWCACHE;
wire [2 : 0] gmem_pat_AWPROT;
wire [3 : 0] gmem_pat_AWQOS;
wire [3 : 0] gmem_pat_AWREGION;
wire [0 : 0] gmem_pat_AWUSER;
wire  gmem_pat_WVALID;
wire  gmem_pat_WREADY;
wire [31 : 0] gmem_pat_WDATA;
wire [3 : 0] gmem_pat_WSTRB;
wire  gmem_pat_WLAST;
wire [0 : 0] gmem_pat_WID;
wire [0 : 0] gmem_pat_WUSER;
wire  gmem_pat_ARVALID;
wire  gmem_pat_ARREADY;
wire [63 : 0] gmem_pat_ARADDR;
wire [0 : 0] gmem_pat_ARID;
wire [7 : 0] gmem_pat_ARLEN;
wire [2 : 0] gmem_pat_ARSIZE;
wire [1 : 0] gmem_pat_ARBURST;
wire [1 : 0] gmem_pat_ARLOCK;
wire [3 : 0] gmem_pat_ARCACHE;
wire [2 : 0] gmem_pat_ARPROT;
wire [3 : 0] gmem_pat_ARQOS;
wire [3 : 0] gmem_pat_ARREGION;
wire [0 : 0] gmem_pat_ARUSER;
wire  gmem_pat_RVALID;
wire  gmem_pat_RREADY;
wire [31 : 0] gmem_pat_RDATA;
wire  gmem_pat_RLAST;
wire [0 : 0] gmem_pat_RID;
wire [0 : 0] gmem_pat_RUSER;
wire [1 : 0] gmem_pat_RRESP;
wire  gmem_pat_BVALID;
wire  gmem_pat_BREADY;
wire [1 : 0] gmem_pat_BRESP;
wire [0 : 0] gmem_pat_BID;
wire [0 : 0] gmem_pat_BUSER;
integer done_cnt = 0;
integer AESL_ready_cnt = 0;
integer ready_cnt = 0;
reg ready_initial;
reg ready_initial_n;
reg ready_last_n;
reg ready_delay_last_n;
reg done_delay_last_n;
reg interface_done = 0;
wire control_read_data_finish;
wire control_write_data_finish;
wire AESL_slave_start;
reg AESL_slave_start_lock = 0;
wire AESL_slave_write_start_in;
wire AESL_slave_write_start_finish;
reg AESL_slave_ready;
wire AESL_slave_output_done;
wire AESL_slave_done;
reg ready_rise = 0;
reg start_rise = 0;
reg slave_start_status = 0;
reg slave_done_status = 0;
reg ap_done_lock = 0;


wire all_finish;
wire ap_clk;
wire ap_rst_n;
wire ap_rst_n_n;

`AUTOTB_DUT `AUTOTB_DUT_INST(
    .s_axi_control_AWADDR(control_AWADDR),
    .s_axi_control_AWVALID(control_AWVALID),
    .s_axi_control_AWREADY(control_AWREADY),
    .s_axi_control_WVALID(control_WVALID),
    .s_axi_control_WREADY(control_WREADY),
    .s_axi_control_WDATA(control_WDATA),
    .s_axi_control_WSTRB(control_WSTRB),
    .s_axi_control_ARADDR(control_ARADDR),
    .s_axi_control_ARVALID(control_ARVALID),
    .s_axi_control_ARREADY(control_ARREADY),
    .s_axi_control_RVALID(control_RVALID),
    .s_axi_control_RREADY(control_RREADY),
    .s_axi_control_RDATA(control_RDATA),
    .s_axi_control_RRESP(control_RRESP),
    .s_axi_control_BVALID(control_BVALID),
    .s_axi_control_BREADY(control_BREADY),
    .s_axi_control_BRESP(control_BRESP),
    .interrupt(control_INTERRUPT),
    .ap_clk(ap_clk),
    .ap_rst_n(ap_rst_n),
    .m_axi_gmem_idx_AWVALID(gmem_idx_AWVALID),
    .m_axi_gmem_idx_AWREADY(gmem_idx_AWREADY),
    .m_axi_gmem_idx_AWADDR(gmem_idx_AWADDR),
    .m_axi_gmem_idx_AWID(gmem_idx_AWID),
    .m_axi_gmem_idx_AWLEN(gmem_idx_AWLEN),
    .m_axi_gmem_idx_AWSIZE(gmem_idx_AWSIZE),
    .m_axi_gmem_idx_AWBURST(gmem_idx_AWBURST),
    .m_axi_gmem_idx_AWLOCK(gmem_idx_AWLOCK),
    .m_axi_gmem_idx_AWCACHE(gmem_idx_AWCACHE),
    .m_axi_gmem_idx_AWPROT(gmem_idx_AWPROT),
    .m_axi_gmem_idx_AWQOS(gmem_idx_AWQOS),
    .m_axi_gmem_idx_AWREGION(gmem_idx_AWREGION),
    .m_axi_gmem_idx_AWUSER(gmem_idx_AWUSER),
    .m_axi_gmem_idx_WVALID(gmem_idx_WVALID),
    .m_axi_gmem_idx_WREADY(gmem_idx_WREADY),
    .m_axi_gmem_idx_WDATA(gmem_idx_WDATA),
    .m_axi_gmem_idx_WSTRB(gmem_idx_WSTRB),
    .m_axi_gmem_idx_WLAST(gmem_idx_WLAST),
    .m_axi_gmem_idx_WID(gmem_idx_WID),
    .m_axi_gmem_idx_WUSER(gmem_idx_WUSER),
    .m_axi_gmem_idx_ARVALID(gmem_idx_ARVALID),
    .m_axi_gmem_idx_ARREADY(gmem_idx_ARREADY),
    .m_axi_gmem_idx_ARADDR(gmem_idx_ARADDR),
    .m_axi_gmem_idx_ARID(gmem_idx_ARID),
    .m_axi_gmem_idx_ARLEN(gmem_idx_ARLEN),
    .m_axi_gmem_idx_ARSIZE(gmem_idx_ARSIZE),
    .m_axi_gmem_idx_ARBURST(gmem_idx_ARBURST),
    .m_axi_gmem_idx_ARLOCK(gmem_idx_ARLOCK),
    .m_axi_gmem_idx_ARCACHE(gmem_idx_ARCACHE),
    .m_axi_gmem_idx_ARPROT(gmem_idx_ARPROT),
    .m_axi_gmem_idx_ARQOS(gmem_idx_ARQOS),
    .m_axi_gmem_idx_ARREGION(gmem_idx_ARREGION),
    .m_axi_gmem_idx_ARUSER(gmem_idx_ARUSER),
    .m_axi_gmem_idx_RVALID(gmem_idx_RVALID),
    .m_axi_gmem_idx_RREADY(gmem_idx_RREADY),
    .m_axi_gmem_idx_RDATA(gmem_idx_RDATA),
    .m_axi_gmem_idx_RLAST(gmem_idx_RLAST),
    .m_axi_gmem_idx_RID(gmem_idx_RID),
    .m_axi_gmem_idx_RUSER(gmem_idx_RUSER),
    .m_axi_gmem_idx_RRESP(gmem_idx_RRESP),
    .m_axi_gmem_idx_BVALID(gmem_idx_BVALID),
    .m_axi_gmem_idx_BREADY(gmem_idx_BREADY),
    .m_axi_gmem_idx_BRESP(gmem_idx_BRESP),
    .m_axi_gmem_idx_BID(gmem_idx_BID),
    .m_axi_gmem_idx_BUSER(gmem_idx_BUSER),
    .m_axi_gmem_pat_AWVALID(gmem_pat_AWVALID),
    .m_axi_gmem_pat_AWREADY(gmem_pat_AWREADY),
    .m_axi_gmem_pat_AWADDR(gmem_pat_AWADDR),
    .m_axi_gmem_pat_AWID(gmem_pat_AWID),
    .m_axi_gmem_pat_AWLEN(gmem_pat_AWLEN),
    .m_axi_gmem_pat_AWSIZE(gmem_pat_AWSIZE),
    .m_axi_gmem_pat_AWBURST(gmem_pat_AWBURST),
    .m_axi_gmem_pat_AWLOCK(gmem_pat_AWLOCK),
    .m_axi_gmem_pat_AWCACHE(gmem_pat_AWCACHE),
    .m_axi_gmem_pat_AWPROT(gmem_pat_AWPROT),
    .m_axi_gmem_pat_AWQOS(gmem_pat_AWQOS),
    .m_axi_gmem_pat_AWREGION(gmem_pat_AWREGION),
    .m_axi_gmem_pat_AWUSER(gmem_pat_AWUSER),
    .m_axi_gmem_pat_WVALID(gmem_pat_WVALID),
    .m_axi_gmem_pat_WREADY(gmem_pat_WREADY),
    .m_axi_gmem_pat_WDATA(gmem_pat_WDATA),
    .m_axi_gmem_pat_WSTRB(gmem_pat_WSTRB),
    .m_axi_gmem_pat_WLAST(gmem_pat_WLAST),
    .m_axi_gmem_pat_WID(gmem_pat_WID),
    .m_axi_gmem_pat_WUSER(gmem_pat_WUSER),
    .m_axi_gmem_pat_ARVALID(gmem_pat_ARVALID),
    .m_axi_gmem_pat_ARREADY(gmem_pat_ARREADY),
    .m_axi_gmem_pat_ARADDR(gmem_pat_ARADDR),
    .m_axi_gmem_pat_ARID(gmem_pat_ARID),
    .m_axi_gmem_pat_ARLEN(gmem_pat_ARLEN),
    .m_axi_gmem_pat_ARSIZE(gmem_pat_ARSIZE),
    .m_axi_gmem_pat_ARBURST(gmem_pat_ARBURST),
    .m_axi_gmem_pat_ARLOCK(gmem_pat_ARLOCK),
    .m_axi_gmem_pat_ARCACHE(gmem_pat_ARCACHE),
    .m_axi_gmem_pat_ARPROT(gmem_pat_ARPROT),
    .m_axi_gmem_pat_ARQOS(gmem_pat_ARQOS),
    .m_axi_gmem_pat_ARREGION(gmem_pat_ARREGION),
    .m_axi_gmem_pat_ARUSER(gmem_pat_ARUSER),
    .m_axi_gmem_pat_RVALID(gmem_pat_RVALID),
    .m_axi_gmem_pat_RREADY(gmem_pat_RREADY),
    .m_axi_gmem_pat_RDATA(gmem_pat_RDATA),
    .m_axi_gmem_pat_RLAST(gmem_pat_RLAST),
    .m_axi_gmem_pat_RID(gmem_pat_RID),
    .m_axi_gmem_pat_RUSER(gmem_pat_RUSER),
    .m_axi_gmem_pat_RRESP(gmem_pat_RRESP),
    .m_axi_gmem_pat_BVALID(gmem_pat_BVALID),
    .m_axi_gmem_pat_BREADY(gmem_pat_BREADY),
    .m_axi_gmem_pat_BRESP(gmem_pat_BRESP),
    .m_axi_gmem_pat_BID(gmem_pat_BID),
    .m_axi_gmem_pat_BUSER(gmem_pat_BUSER));
assign ap_clk = AESL_clock;
assign ap_rst_n = AESL_reset;
assign ap_rst_n_n = ~AESL_reset;
assign AESL_reset = dut_rst;
assign AESL_start = svtb_top.misc_if.tb2dut_ap_start;
assign AESL_ready = svtb_top.misc_if.dut2tb_ap_ready;
assign AESL_done  = svtb_top.misc_if.dut2tb_ap_done;
assign all_finish = svtb_top.misc_if.finished;
initial begin : initial_process
    integer proc_rand;
    rst = 0;
    # 100;
    repeat(0+3) @ (posedge AESL_clock);
    # 0.1;
    rst = 1;
end
initial begin : initial_process_for_dut_rst
    integer proc_rand;
    dut_rst = 0;
    # 100;
    repeat(3) @ (posedge AESL_clock);
    # 0.1;
    dut_rst = 1;
end
initial begin
    AESL_clock = 0;
    forever #`AUTOTB_CLOCK_PERIOD_DIV2 AESL_clock = ~AESL_clock;
end

    sv_module_top svtb_top();

////////////////////////////////////////////
// progress and performance
////////////////////////////////////////////

task wait_start();
    while (~AESL_start) begin
        @ (posedge AESL_clock);
    end
endtask

reg [31:0] clk_cnt = 0;
reg AESL_ready_p1;
reg AESL_start_p1;

always @ (posedge AESL_clock) begin
    if (AESL_reset == 0) begin
        clk_cnt <= 32'h0;
        AESL_ready_p1 <= 1'b0;
        AESL_start_p1 <= 1'b0;
    end
    else begin
        clk_cnt <= clk_cnt + 1;
        AESL_ready_p1 <= AESL_ready;
        AESL_start_p1 <= AESL_start;
    end
end

reg [31:0] start_timestamp [0:AUTOTB_TRANSACTION_NUM - 1];
reg [31:0] start_cnt;
reg [31:0] ready_timestamp [0:AUTOTB_TRANSACTION_NUM - 1];
reg [31:0] ap_ready_cnt;
reg [31:0] finish_timestamp [0:AUTOTB_TRANSACTION_NUM - 1];
reg [31:0] finish_cnt;
reg [31:0] lat_total;
event report_progress;

always @(posedge AESL_clock)
begin
    if (finish_cnt == AUTOTB_TRANSACTION_NUM - 1 && AESL_done == 1'b1)
        lat_total = clk_cnt - start_timestamp[0];
end

initial begin
    start_cnt = 0;
    finish_cnt = 0;
    ap_ready_cnt = 0;
    wait (AESL_reset == 1);
    wait_start();
    start_timestamp[start_cnt] = clk_cnt;
    start_cnt = start_cnt + 1;
    if (AESL_done) begin
        finish_timestamp[finish_cnt] = clk_cnt;
        finish_cnt = finish_cnt + 1;
    end
    -> report_progress;
    forever begin
        @ (posedge AESL_clock);
        if (start_cnt < AUTOTB_TRANSACTION_NUM) begin
            if ((AESL_start && AESL_ready_p1)||(AESL_start && ~AESL_start_p1)) begin
                start_timestamp[start_cnt] = clk_cnt;
                start_cnt = start_cnt + 1;
            end
        end
        if (ap_ready_cnt < AUTOTB_TRANSACTION_NUM) begin
            if (AESL_start_p1 && AESL_ready_p1) begin
                ready_timestamp[ap_ready_cnt] = clk_cnt;
                ap_ready_cnt = ap_ready_cnt + 1;
            end
        end
        if (finish_cnt < AUTOTB_TRANSACTION_NUM) begin
            if (AESL_done) begin
                finish_timestamp[finish_cnt] = clk_cnt;
                finish_cnt = finish_cnt + 1;
            end
        end
        -> report_progress;
    end
end

reg [31:0] progress_timeout;

initial begin : simulation_progress
    real intra_progress;
    wait (AESL_reset == 1);
    progress_timeout = PROGRESS_TIMEOUT;
    $display("////////////////////////////////////////////////////////////////////////////////////");
    $display("// Inter-Transaction Progress: Completed Transaction / Total Transaction");
    $display("// Intra-Transaction Progress: Measured Latency / Latency Estimation * 100%%");
    $display("//");
    $display("// RTL Simulation : \"Inter-Transaction Progress\" [\"Intra-Transaction Progress\"] @ \"Simulation Time\"");
    $display("////////////////////////////////////////////////////////////////////////////////////");
    print_progress();
    while (finish_cnt < AUTOTB_TRANSACTION_NUM) begin
        @ (report_progress);
        if (finish_cnt < AUTOTB_TRANSACTION_NUM) begin
            if (AESL_done) begin
                print_progress();
                progress_timeout = PROGRESS_TIMEOUT;
            end else begin
                if (progress_timeout == 0) begin
                    print_progress();
                    progress_timeout = PROGRESS_TIMEOUT;
                end else begin
                    progress_timeout = progress_timeout - 1;
                end
            end
        end
    end
    print_progress();
    $display("////////////////////////////////////////////////////////////////////////////////////");
    calculate_performance();
end

task get_intra_progress(output real intra_progress);
    begin
        if (start_cnt > finish_cnt) begin
            intra_progress = clk_cnt - start_timestamp[finish_cnt];
        end else if(finish_cnt > 0) begin
            intra_progress = LATENCY_ESTIMATION;
        end else begin
            intra_progress = 0;
        end
        intra_progress = intra_progress / LATENCY_ESTIMATION;
    end
endtask

task print_progress();
    real intra_progress;
    begin
        if (LATENCY_ESTIMATION > 0) begin
            get_intra_progress(intra_progress);
            $display("// RTL Simulation : %0d / %0d [%2.2f%%] @ \"%0t\"", finish_cnt, AUTOTB_TRANSACTION_NUM, intra_progress * 100, $time);
        end else begin
            $display("// RTL Simulation : %0d / %0d [n/a] @ \"%0t\"", finish_cnt, AUTOTB_TRANSACTION_NUM, $time);
        end
    end
endtask

task calculate_performance();
    integer i;
    integer fp;
    reg [31:0] latency [0:AUTOTB_TRANSACTION_NUM - 1];
    reg [31:0] latency_min;
    reg [31:0] latency_max;
    reg [31:0] latency_total;
    reg [31:0] latency_average;
    reg [31:0] interval [0:AUTOTB_TRANSACTION_NUM - 2];
    reg [31:0] interval_min;
    reg [31:0] interval_max;
    reg [31:0] interval_total;
    reg [31:0] interval_average;
    reg [31:0] total_execute_time;
    begin
        latency_min = -1;
        latency_max = 0;
        latency_total = 0;
        interval_min = -1;
        interval_max = 0;
        interval_total = 0;
        total_execute_time = lat_total;

        for (i = 0; i < AUTOTB_TRANSACTION_NUM; i = i + 1) begin
            // calculate latency
            latency[i] = finish_timestamp[i] - start_timestamp[i];
            if (latency[i] > latency_max) latency_max = latency[i];
            if (latency[i] < latency_min) latency_min = latency[i];
            latency_total = latency_total + latency[i];
            // calculate interval
            if (AUTOTB_TRANSACTION_NUM == 1) begin
                interval[i] = 0;
                interval_max = 0;
                interval_min = 0;
                interval_total = 0;
            end else if (i < AUTOTB_TRANSACTION_NUM - 1) begin
                interval[i] = start_timestamp[i + 1] - start_timestamp[i];
                if (interval[i] > interval_max) interval_max = interval[i];
                if (interval[i] < interval_min) interval_min = interval[i];
                interval_total = interval_total + interval[i];
            end
        end

        latency_average = latency_total / AUTOTB_TRANSACTION_NUM;
        if (AUTOTB_TRANSACTION_NUM == 1) begin
            interval_average = 0;
        end else begin
            interval_average = interval_total / (AUTOTB_TRANSACTION_NUM - 1);
        end

        fp = $fopen(`AUTOTB_LAT_RESULT_FILE, "w");

        $fdisplay(fp, "$MAX_LATENCY = \"%0d\"", latency_max);
        $fdisplay(fp, "$MIN_LATENCY = \"%0d\"", latency_min);
        $fdisplay(fp, "$AVER_LATENCY = \"%0d\"", latency_average);
        $fdisplay(fp, "$MAX_THROUGHPUT = \"%0d\"", interval_max);
        $fdisplay(fp, "$MIN_THROUGHPUT = \"%0d\"", interval_min);
        $fdisplay(fp, "$AVER_THROUGHPUT = \"%0d\"", interval_average);
        $fdisplay(fp, "$TOTAL_EXECUTE_TIME = \"%0d\"", total_execute_time);

        $fclose(fp);

        fp = $fopen(`AUTOTB_PER_RESULT_TRANS_FILE, "w");

        $fdisplay(fp, "%20s%16s%16s", "", "latency", "interval");
        if (AUTOTB_TRANSACTION_NUM == 1) begin
            i = 0;
            $fdisplay(fp, "transaction%8d:%16d%16d", i, latency[i], interval[i]);
        end else begin
            for (i = 0; i < AUTOTB_TRANSACTION_NUM; i = i + 1) begin
                if (i < AUTOTB_TRANSACTION_NUM - 1) begin
                    $fdisplay(fp, "transaction%8d:%16d%16d", i, latency[i], interval[i]);
                end else begin
                    $fdisplay(fp, "transaction%8d:%16d               x", i, latency[i]);
                end
            end
        end

        $fclose(fp);
    end
endtask


////////////////////////////////////////////
// Dependence Check
////////////////////////////////////////////

`ifndef POST_SYN

`endif
///////////////////////////////////////////////////////
// dataflow status monitor
///////////////////////////////////////////////////////
dataflow_monitor U_dataflow_monitor(
    .clock(AESL_clock),
    .reset(~rst),
    .finish(all_finish));

`include "fifo_para.vh"
endmodule
