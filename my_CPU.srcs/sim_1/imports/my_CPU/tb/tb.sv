
`timescale 1ns / 1ps

module tb;

    reg clk;
    reg rst;

    wire [31:0] inst_addr;
    wire [31:0] inst_rdata;

    wire [31:0] data_addr;
    wire [31:0] data_wdata;
    wire [31:0] data_rdata;
    wire [3:0] data_we;
    wire data_en;

    reg [31:0] imem [0:255];
    reg [31:0] dmem [0:255];

    integer i;

    cpu uut (
        .clk(clk),
        .rst(rst),
        .inst_addr(inst_addr),
        .inst_rdata(inst_rdata),
        .data_addr(data_addr),
        .data_wdata(data_wdata),
        .data_en(data_en),
        .data_we(data_we),
        .data_rdata(data_rdata)
    );

    // 时钟
    always #5 clk = ~clk;

    // 指令读取
    assign inst_rdata = imem[(inst_addr - 32'h80000000) >> 2];

    // 数据读取
    assign data_rdata = dmem[(data_addr - 32'h80400000) >> 2];

    // 数据存储器写入
    always @(posedge clk) begin
        if (data_en) begin
            for (i = 0; i < 4; i = i + 1) begin
                if (data_we[i])
                    dmem[(data_addr - 32'h80400000) >> 2]
                        [i*8 +: 8] <= data_wdata[i*8 +: 8];
            end
        end
    end

    initial begin

        clk = 0;
        rst = 1;

        // 初始化指令存储器
        for (i = 0; i < 256; i = i + 1)
            imem[i] = 32'h00000000;

        // 初始化数据存储器
        for (i = 0; i < 256; i = i + 1)
            dmem[i] = 32'h00000000;

        // 测试程序
        imem[0] = 32'h3C088040; // lui $t0, 0x8040
        imem[1] = 32'h35080000; // ori $t0, $t0, 0
        imem[2] = 32'h3C0980FF; // lui $t1, 0x80FF
        imem[3] = 32'h35297F01; // ori $t1, $t1, 0x7F01
        imem[4] = 32'hAD090000; // sw  $t1, 0($t0)
        imem[5] = 32'h810A0000; // lb  $t2, 0($t0)
        imem[6] = 32'h910B0000; // lbu $t3, 0($t0)
        imem[7] = 32'h850C0002; // lh  $t4, 2($t0)
        imem[8] = 32'h950D0002; // lhu $t5, 2($t0)

        // 复位
        #20;
        rst = 0;

        // 等待指令执行
        #500;

        // 检查结果
        $display("========== LOAD TEST ==========");

        if (uut.ID.regfile.rf[10] === 32'h00000001)
            $display("PASS LB  : %h", uut.ID.regfile.rf[10]);
        else
            $display("FAIL LB  : %h", uut.ID.regfile.rf[10]);

        if (uut.ID.regfile.rf[11] === 32'h00000001)
            $display("PASS LBU : %h", uut.ID.regfile.rf[11]);
        else
            $display("FAIL LBU : %h", uut.ID.regfile.rf[11]);

        if (uut.ID.regfile.rf[12] === 32'hFFFF80FF)
            $display("PASS LH  : %h", uut.ID.regfile.rf[12]);
        else
            $display("FAIL LH  : %h", uut.ID.regfile.rf[12]);

        if (uut.ID.regfile.rf[13] === 32'h000080FF)
            $display("PASS LHU : %h", uut.ID.regfile.rf[13]);
        else
            $display("FAIL LHU : %h", uut.ID.regfile.rf[13]);

        $display("================================");

        $finish;
    end
    
endmodule
