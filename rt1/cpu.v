

module cpu(
    input wire clk,
    input wire rst,

    output wire [31:0]inst_addr,
    input wire [31:0]inst_rdata,

    output wire [31:0]data_addr,
    output wire [31:0]data_wdata,
    output wire data_en,
    output wire [3:0]data_we,
    input wire [31:0]data_rdata 
);


wire        pre_IF_ready_go;


wire [31:0] IF_pc;
wire [31:0] pIF_pc;
wire [31:0] pIF_pc_plus_4;
wire [31:0] pIF_pc_plus_8;

wire [31:0] IF_instr;
wire [31:0] IF_pc_plus_4;
wire [31:0] IF_pc_plus_8;
wire        IF_ready_go;

wire [31:0] ID_instr;
wire [31:0] ID_pc_plus_4;
wire [31:0] ID_pc_plus_8;
wire [31:0] ID_imm;
wire [4:0]  ID_shamt;
wire [4:0]  ID_reg_write_addr;
wire        ID_RegWrite;
wire [1:0]  ID_ALUSrc;
wire [1:0]  ID_MemtoReg;
wire        ID_MemWrite;
wire        ID_MemRead;
wire [1:0]  sel_next_pc;
wire [3:0]  ID_alu_control;
wire [31:0] ID_reg_read_data1;
wire [31:0] ID_reg_read_data2;
wire [4:0]  ID_rs;
wire [4:0]  ID_rt;
wire        ID_ready_go;
wire        ID_rsUsed;
wire        ID_rtUsed;
wire        ID_mem_load_type;
wire        ID_op_sb;
wire        ID_op_sh;


wire [1:0]  ForwardA;
wire [1:0]  ForwardB;

wire [1:0]  BranchForwardA;
wire [1:0]  BranchForwardB;

wire [31:0] EX_instr;
wire [31:0] EX_imm;
wire [4:0]  EX_shamt;
wire [4:0]  EX_reg_write_addr;
wire        EX_RegWrite;
wire [1:0]  EX_ALUSrc;
wire [1:0]  EX_MemtoReg;
wire        EX_MemWrite;
wire [3:0]  EX_alu_control;
wire [31:0] EX_reg_read_data1;
wire [31:0] EX_reg_read_data2;
wire [31:0] EX_pc_plus_8;

wire [4:0]  EX_rs;
wire [4:0]  EX_rt;

wire [31:0] EX_alu_result;
wire [31:0] EX_mem_addr;
wire        EX_ready_go;
wire        EX_MemRead;
wire        EX_mem_load_type;
wire        EX_op_sb;
wire        EX_op_sh;


wire [31:0] MEM_instr;
wire [4:0]  MEM_reg_write_addr;
wire        MEM_RegWrite;
wire [1:0]  MEM_MemtoReg;
wire        MEM_MemWrite;
wire [31:0] MEM_pc_plus_8;
wire [31:0] MEM_alu_result;
wire [31:0] MEM_mem_addr;
wire [31:0] MEM_reg_read_data2;
wire [31:0] MEM_mem_read_data;
wire        MEM_ready_go;
wire        MEM_mem_load_type;
wire [31:0] mem_forward_data;
wire        MEM_op_sb;
wire        MEM_op_sh;


wire [31:0] WB_instr;
wire [4:0]  WB_reg_write_addr;
wire        WB_RegWrite;
wire [1:0]  WB_MemtoReg;
wire [31:0] WB_pc_plus_8;
wire [31:0] WB_alu_result;
wire [31:0] WB_mem_read_data;
wire [31:0] WB_reg_write_data;
wire        WB_ready_go;

wire        Stall;

pre_IF_stage pre_IF(
    .pc_i(IF_pc),
    .instr(ID_instr),
    .ID_sel_next_pc(sel_next_pc), 
    .ID_imm(ID_imm),
    .ID_reg_read_data1(ID_reg_read_data1),
    .ID_pc_plus_4(ID_pc_plus_4),

    .IF_pc_o(pIF_pc),
    .IF_pc_plus_4(pIF_pc_plus_4),
    .IF_pc_plus_8(pIF_pc_plus_8),
    .pre_IF_ready_go(pre_IF_ready_go)
);

IF_res if_res(
    .clk(clk),
    .rst(rst),
    .IF_pc_i(pIF_pc),
    .IF_pc_plus_4_i(pIF_pc_plus_4),
    .IF_pc_plus_8_i(pIF_pc_plus_8),
    .pre_IF_ready_go(pre_IF_ready_go),
    .Stall(Stall),

    .IF_pc_o(IF_pc),
    .IF_pc_plus_4_o(IF_pc_plus_4),
    .IF_pc_plus_8_o(IF_pc_plus_8)
);



IF_stage IF(
    .pc(IF_pc),
    .inst_rdata(inst_rdata),

    .inst_addr(inst_addr),
    .IF_instr(IF_instr),
    .IF_ready_go(IF_ready_go)
);

ID_res id_res(
    .clk(clk),
    .rst(rst),
    .IF_pc_plus_4_i(IF_pc_plus_4),
    .IF_pc_plus_8_i(IF_pc_plus_8),
    .IF_instr_i(IF_instr),
    .IF_ready_go(IF_ready_go),
    .Stall(Stall),
    .ID_sel_next_pc(sel_next_pc),//判断flush
    
    .IF_pc_plus_4_o(ID_pc_plus_4),
    .IF_pc_plus_8_o(ID_pc_plus_8),
    .IF_instr_o(ID_instr)
);

ID_stage ID(
    .clk(clk),
    .rst(rst),
    .IF_instr(ID_instr),
    .WB_RegWrite(WB_RegWrite),
    .WB_reg_write_addr(WB_reg_write_addr),
    .WB_reg_write_data(WB_reg_write_data),
    .BranchForwardA(BranchForwardA),
    .BranchForwardB(BranchForwardB),
    .MEM_alu_result(MEM_alu_result),
    .EX_alu_result(EX_alu_result),

    .ID_imm(ID_imm),
    .ID_shamt(ID_shamt),
    .ID_reg_write_addr(ID_reg_write_addr),
    .ID_RegWrite(ID_RegWrite),
    .ID_ALUSrc(ID_ALUSrc),
    .ID_MemtoReg(ID_MemtoReg),
    .ID_MemWrite(ID_MemWrite),
    .ID_MemRead(ID_MemRead),
    .ID_sel_next_pc(sel_next_pc),
    .ID_alu_control(ID_alu_control),
    .forward_a_src(ID_reg_read_data1),
    .forward_b_src(ID_reg_read_data2),
    .ID_rs(ID_rs),
    .ID_rt(ID_rt),
    .ID_ready_go(ID_ready_go),
    .ID_rsUsed(ID_rsUsed),
    .ID_rtUsed(ID_rtUsed),
    .ID_mem_load_type(ID_mem_load_type),
    .ID_op_sb(ID_op_sb),
    .ID_op_sh(ID_op_sh)
);

branch_forwarding_unit BranchForwarding_unit(
    .rs(ID_rs),
    .rt(ID_rt),
    .EX_rd(EX_reg_write_addr),
    .EX_RegWrite(EX_RegWrite),
    .MEM_rd(MEM_reg_write_addr),
    .MEM_RegWrite(MEM_RegWrite),
    .WB_rd(WB_reg_write_addr),
    .WB_RegWrite(WB_RegWrite),

    .ForwardA(BranchForwardA),
    .ForwardB(BranchForwardB)
);

hazard_detection_unit HDU(
    .EX_MemRead(EX_MemRead),
    .EX_rt(EX_rt),

    .MEM_MemRead(MEM_MemRead),
    .MEM_rd(MEM_reg_write_addr),

    .ID_rs(ID_rs),
    .ID_rt(ID_rt),
    .ID_rsUsed(ID_rsUsed),
    .ID_rtUsed(ID_rtUsed),

    .Stall(Stall)
);

EX_res ex_res(
    .clk(clk),
    .rst(rst),
    .ID_instr_i(ID_instr),
    .ID_imm_i(ID_imm),
    .ID_shamt_i(ID_shamt),
    .ID_reg_write_addr_i(ID_reg_write_addr),
    .ID_RegWrite_i(ID_RegWrite),
    .ID_ALUSrc_i(ID_ALUSrc),
    .ID_MemtoReg_i(ID_MemtoReg),
    .ID_MemWrite_i(ID_MemWrite),
    .ID_MemRead_i(ID_MemRead),
    .ID_alu_control_i(ID_alu_control),
    .ID_reg_read_data1_i(ID_reg_read_data1),
    .ID_reg_read_data2_i(ID_reg_read_data2),
    .ID_pc_plus_8_i(ID_pc_plus_8),
    .ID_rs_i(ID_rs),
    .ID_rt_i(ID_rt),
    .ID_ready_go(ID_ready_go),
    .Stall(Stall),
    .ID_mem_load_type_i(ID_mem_load_type),
    .ID_op_sb_i(ID_op_sb),
    .ID_op_sh_i(ID_op_sh),

    .ID_instr_o(EX_instr),
    .ID_imm_o(EX_imm),
    .ID_shamt_o(EX_shamt),
    .ID_reg_write_addr_o(EX_reg_write_addr),
    .ID_RegWrite_o(EX_RegWrite),
    .ID_ALUSrc_o(EX_ALUSrc),
    .ID_MemtoReg_o(EX_MemtoReg),
    .ID_MemWrite_o(EX_MemWrite),
    .ID_MemRead_o(EX_MemRead),
    .ID_alu_control_o(EX_alu_control),
    .ID_reg_read_data1_o(EX_reg_read_data1),
    .ID_reg_read_data2_o(EX_reg_read_data2),
    .ID_pc_plus_8_o(EX_pc_plus_8),
    .ID_rs_o(EX_rs),
    .ID_rt_o(EX_rt),
    .ID_mem_load_type_o(EX_mem_load_type),
    .ID_op_sb_o(EX_op_sb),
    .ID_op_sh_o(EX_op_sh)
);

forwarding_unit Forwarding_unit(
    .rs(EX_rs),
    .rt(EX_rt),
    .MEM_rd(MEM_reg_write_addr),
    .MEM_RegWrite(MEM_RegWrite),
    .WB_rd(WB_reg_write_addr),
    .WB_RegWrite(WB_RegWrite),

    .ForwardA(ForwardA),
    .ForwardB(ForwardB)
);

EX_stage EX(
    .ID_alu_control(EX_alu_control),
    .ID_ALUSrc(EX_ALUSrc),
    .ID_reg_read_data1(EX_reg_read_data1),
    .ID_reg_read_data2(EX_reg_read_data2),
    .ID_shamt(EX_shamt),
    .ID_imm(EX_imm),

    .mem_forward_data(mem_forward_data),
    .WB_reg_write_data(WB_reg_write_data),
    .ForwardA(ForwardA),
    .ForwardB(ForwardB),

    .EX_alu_result(EX_alu_result),
    .EX_mem_addr(EX_mem_addr),
    .EX_ready_go(EX_ready_go)
    
);

MEM_res mem_res(
    .clk(clk),
    .rst(rst),
    .EX_instr_i(EX_instr),
    .EX_reg_write_addr_i(EX_reg_write_addr),
    .EX_RegWrite_i(EX_RegWrite),
    .EX_MemtoReg_i(EX_MemtoReg),
    .EX_MemWrite_i(EX_MemWrite),
    .EX_MemRead_i(EX_MemRead),
    .EX_pc_plus_8_i(EX_pc_plus_8),
    .EX_alu_result_i(EX_alu_result),
    .EX_mem_addr_i(EX_mem_addr),
    .EX_reg_read_data2_i(EX_reg_read_data2),
    .EX_ready_go(EX_ready_go),
    .EX_mem_load_type_i(EX_mem_load_type),
    .EX_op_sb_i(EX_op_sb),
    .EX_op_sh_i(EX_op_sh),

    .EX_instr_o(MEM_instr),
    .EX_reg_write_addr_o(MEM_reg_write_addr),
    .EX_RegWrite_o(MEM_RegWrite),
    .EX_MemtoReg_o(MEM_MemtoReg),
    .EX_MemWrite_o(MEM_MemWrite),
    .EX_MemRead_o(MEM_MemRead),
    .EX_pc_plus_8_o(MEM_pc_plus_8),
    .EX_alu_result_o(MEM_alu_result),
    .EX_mem_addr_o(MEM_mem_addr),
    .EX_reg_read_data2_o(MEM_reg_read_data2),
    .EX_mem_load_type_o(MEM_mem_load_type),
    .EX_op_sb_o(MEM_op_sb),
    .EX_op_sh_o(MEM_op_sh)

);

MEM_stage MEM(
    .clk(clk),
    .EX_MemWrite(MEM_MemWrite),
    .EX_MemRead(MEM_MemRead),
    .EX_reg_read_data2(MEM_reg_read_data2),
    .EX_mem_addr(MEM_mem_addr),

    .EX_alu_result(MEM_alu_result),
    .EX_MemtoReg(MEM_MemtoReg),
    .EX_pc_plus_8(MEM_pc_plus_8),
    .EX_instr(MEM_instr),

    .data_rdata(data_rdata),
    
    .EX_mem_load_type(MEM_mem_load_type),

    .EX_op_sb(MEM_op_sb),
    .EX_op_sh(MEM_op_sh),


    .MEM_mem_read_data(MEM_mem_read_data),
    .MEM_ready_go(MEM_ready_go),

    .data_addr(data_addr),
    .data_wdata(data_wdata),
    .data_we(data_we),
    .data_en(data_en),

    .mem_forward_data(mem_forward_data)

);


WB_res wb_res(
    .clk(clk),
    .rst(rst),
    .MEM_instr_i(MEM_instr),
    .MEM_reg_write_addr_i(MEM_reg_write_addr),
    .MEM_RegWrite_i(MEM_RegWrite),
    .MEM_MemtoReg_i(MEM_MemtoReg),
    .MEM_pc_plus_8_i(MEM_pc_plus_8),
    .MEM_alu_result_i(MEM_alu_result),
    .MEM_mem_read_data_i(MEM_mem_read_data),
    .MEM_ready_go(MEM_ready_go),

    .MEM_instr_o(WB_instr),
    .WB_reg_write_addr_o(WB_reg_write_addr),
    .WB_RegWrite_o(WB_RegWrite),
    .MEM_MemtoReg_o(WB_MemtoReg),
    .MEM_pc_plus_8_o(WB_pc_plus_8),
    .MEM_alu_result_o(WB_alu_result),
    .MEM_mem_read_data_o(WB_mem_read_data)
);

WB_stage WB(
    .MEM_instr(WB_instr),
    .MEM_alu_result(WB_alu_result),
    .MEM_pc_plus_8(WB_pc_plus_8),
    .MEM_mem_read_data(WB_mem_read_data),
    .MEM_MemtoReg(WB_MemtoReg),
    .WB_reg_write_data(WB_reg_write_data),
    .WB_ready_go(WB_ready_go)
);

endmodule