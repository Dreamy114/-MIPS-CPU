
`timescale 1ns/1ps

module tb_basic;

reg clk;
reg rst;

top dut(
    .clk(clk),
    .rst(rst)
);

always #5 clk = ~clk;

initial begin
    clk = 1'b0;
    rst = 1'b1;

    #20;
    rst = 1'b0;


    #1000;


    $display("       CPU BASIC TEST");


    // 算术运算
    if ($signed(dut.cpu_u.ID.regfile.rf[8]) == 4660)
        $display("PASS R8  = %0d", $signed(dut.cpu_u.ID.regfile.rf[8]));
    else
        $display("FAIL R8  = %0d, expected 4660", $signed(dut.cpu_u.ID.regfile.rf[8]));

    if ($signed(dut.cpu_u.ID.regfile.rf[9]) == 22136)
        $display("PASS R9  = %0d", $signed(dut.cpu_u.ID.regfile.rf[9]));
    else
        $display("FAIL R9  = %0d, expected 22136", $signed(dut.cpu_u.ID.regfile.rf[9]));

    if ($signed(dut.cpu_u.ID.regfile.rf[10]) == 26796)
        $display("PASS R10 = %0d", $signed(dut.cpu_u.ID.regfile.rf[10]));
    else
        $display("FAIL R10 = %0d, expected 26796", $signed(dut.cpu_u.ID.regfile.rf[10]));

    if ($signed(dut.cpu_u.ID.regfile.rf[11]) == -17476)
        $display("PASS R11 = %0d", $signed(dut.cpu_u.ID.regfile.rf[11]));
    else
        $display("FAIL R11 = %0d, expected -17476", $signed(dut.cpu_u.ID.regfile.rf[11]));

    // 逻辑运算
    if ($signed(dut.cpu_u.ID.regfile.rf[12]) == 4656)
        $display("PASS R12 = %0d", $signed(dut.cpu_u.ID.regfile.rf[12]));
    else
        $display("FAIL R12 = %0d, expected 4656", $signed(dut.cpu_u.ID.regfile.rf[12]));

    if ($signed(dut.cpu_u.ID.regfile.rf[13]) == 22140)
        $display("PASS R13 = %0d", $signed(dut.cpu_u.ID.regfile.rf[13]));
    else
        $display("FAIL R13 = %0d, expected 22140", $signed(dut.cpu_u.ID.regfile.rf[13]));

    if ($signed(dut.cpu_u.ID.regfile.rf[14]) == 17484)
        $display("PASS R14 = %0d", $signed(dut.cpu_u.ID.regfile.rf[14]));
    else
        $display("FAIL R14 = %0d, expected 17484", $signed(dut.cpu_u.ID.regfile.rf[14]));

    if ($signed(dut.cpu_u.ID.regfile.rf[15]) == -22141)
        $display("PASS R15 = %0d", $signed(dut.cpu_u.ID.regfile.rf[15]));
    else
        $display("FAIL R15 = %0d, expected -22141", $signed(dut.cpu_u.ID.regfile.rf[15]));

    // 立即数
    if ($signed(dut.cpu_u.ID.regfile.rf[16]) == -2147483648)
        $display("PASS R16 = %0d", $signed(dut.cpu_u.ID.regfile.rf[16]));
    else
        $display("FAIL R16 = %0d, expected -2147483648", $signed(dut.cpu_u.ID.regfile.rf[16]));

    if ($signed(dut.cpu_u.ID.regfile.rf[17]) == 52)
        $display("PASS R17 = %0d", $signed(dut.cpu_u.ID.regfile.rf[17]));
    else
        $display("FAIL R17 = %0d, expected 52", $signed(dut.cpu_u.ID.regfile.rf[17]));

    if ($signed(dut.cpu_u.ID.regfile.rf[18]) == 37428)
        $display("PASS R18 = %0d", $signed(dut.cpu_u.ID.regfile.rf[18]));
    else
        $display("FAIL R18 = %0d, expected 37428", $signed(dut.cpu_u.ID.regfile.rf[18]));

    if ($signed(dut.cpu_u.ID.regfile.rf[19]) == 37579)
        $display("PASS R19 = %0d", $signed(dut.cpu_u.ID.regfile.rf[19]));
    else
        $display("FAIL R19 = %0d, expected 37579", $signed(dut.cpu_u.ID.regfile.rf[19]));

    // 移位
    if ($signed(dut.cpu_u.ID.regfile.rf[20]) == 74560)
        $display("PASS R20 = %0d", $signed(dut.cpu_u.ID.regfile.rf[20]));
    else
        $display("FAIL R20 = %0d, expected 74560", $signed(dut.cpu_u.ID.regfile.rf[20]));

    if ($signed(dut.cpu_u.ID.regfile.rf[21]) == 4660)
        $display("PASS R21 = %0d", $signed(dut.cpu_u.ID.regfile.rf[21]));
    else
        $display("FAIL R21 = %0d, expected 4660", $signed(dut.cpu_u.ID.regfile.rf[21]));

    if ($signed(dut.cpu_u.ID.regfile.rf[22]) == -8)
        $display("PASS R22 = %0d", $signed(dut.cpu_u.ID.regfile.rf[22]));
    else
        $display("FAIL R22 = %0d, expected -8", $signed(dut.cpu_u.ID.regfile.rf[22]));

    if ($signed(dut.cpu_u.ID.regfile.rf[23]) == -4)
        $display("PASS R23 = %0d", $signed(dut.cpu_u.ID.regfile.rf[23]));
    else
        $display("FAIL R23 = %0d, expected -4", $signed(dut.cpu_u.ID.regfile.rf[23]));

    // 比较
    if ($signed(dut.cpu_u.ID.regfile.rf[24]) == 1)
        $display("PASS R24 = %0d", $signed(dut.cpu_u.ID.regfile.rf[24]));
    else
        $display("FAIL R24 = %0d, expected 1", $signed(dut.cpu_u.ID.regfile.rf[24]));

    if ($signed(dut.cpu_u.ID.regfile.rf[25]) == 0)
        $display("PASS R25 = %0d", $signed(dut.cpu_u.ID.regfile.rf[25]));
    else
        $display("FAIL R25 = %0d, expected 0", $signed(dut.cpu_u.ID.regfile.rf[25]));

    // 访存
    if ($signed(dut.cpu_u.ID.regfile.rf[28]) == 4951)
        $display("PASS R28 = %0d", $signed(dut.cpu_u.ID.regfile.rf[28]));
    else
        $display("FAIL R28 = %0d, expected 4951", $signed(dut.cpu_u.ID.regfile.rf[28]));

    if ($signed(dut.cpu_u.ID.regfile.rf[29]) == 9611)
        $display("PASS R29 = %0d", $signed(dut.cpu_u.ID.regfile.rf[29]));
    else
        $display("FAIL R29 = %0d, expected 9611", $signed(dut.cpu_u.ID.regfile.rf[29]));

    if ($signed(dut.cpu_u.ID.regfile.rf[30]) == 87)
        $display("PASS R30 = %0d", $signed(dut.cpu_u.ID.regfile.rf[30]));
    else
        $display("FAIL R30 = %0d, expected 87", $signed(dut.cpu_u.ID.regfile.rf[30]));

    if ($signed(dut.cpu_u.ID.regfile.rf[7]) == 305430359)
        $display("PASS R7  = %0d", $signed(dut.cpu_u.ID.regfile.rf[7]));
    else
        $display("FAIL R7  = %0d, expected 305430359", $signed(dut.cpu_u.ID.regfile.rf[7]));

    // 分支
    if ($signed(dut.cpu_u.ID.regfile.rf[1]) == 8738)
        $display("PASS R1  = %0d", $signed(dut.cpu_u.ID.regfile.rf[1]));
    else
        $display("FAIL R1  = %0d, expected 8738", $signed(dut.cpu_u.ID.regfile.rf[1]));

    if ($signed(dut.cpu_u.ID.regfile.rf[2]) == 17476)
        $display("PASS R2  = %0d", $signed(dut.cpu_u.ID.regfile.rf[2]));
    else
        $display("FAIL R2  = %0d, expected 17476", $signed(dut.cpu_u.ID.regfile.rf[2]));

    // 跳转
    if ($signed(dut.cpu_u.ID.regfile.rf[4]) == 17476)
        $display("PASS R4  = %0d", $signed(dut.cpu_u.ID.regfile.rf[4]));
    else
        $display("FAIL R4  = %0d, expected 17476", $signed(dut.cpu_u.ID.regfile.rf[4]));

    if ($signed(dut.cpu_u.ID.regfile.rf[3]) == 30583)
        $display("PASS R3  = %0d", $signed(dut.cpu_u.ID.regfile.rf[3]));
    else
        $display("FAIL R3  = %0d, expected 30583", $signed(dut.cpu_u.ID.regfile.rf[3]));

    if ($signed(dut.cpu_u.ID.regfile.rf[5]) == 21845)
        $display("PASS R5  = %0d", $signed(dut.cpu_u.ID.regfile.rf[5]));
    else
        $display("FAIL R5  = %0d, expected 21845", $signed(dut.cpu_u.ID.regfile.rf[5]));

    if ($signed(dut.cpu_u.ID.regfile.rf[6]) == 26214)
        $display("PASS R6  = %0d", $signed(dut.cpu_u.ID.regfile.rf[6]));
    else
        $display("FAIL R6  = %0d, expected 26214", $signed(dut.cpu_u.ID.regfile.rf[6]));

    // JAL 返回地址
    if (dut.cpu_u.ID.regfile.rf[31] == 32'h800000A0)
        $display("PASS R31 = 0x%08h", dut.cpu_u.ID.regfile.rf[31]);
    else
        $display("FAIL R31 = 0x%08h, expected 0x800000A0",
                 dut.cpu_u.ID.regfile.rf[31]);

    $display("");
    $display("       TEST FINISHED");
    $display("");

    $finish;
end

endmodule
