// Module: alu
// Descrição:
//   Unidade Lógica e Aritmética do processador RISC-V
//   (arquitetura Single Cycle).
//
// Funções suportadas (RV32I básico):
//   - ADD  : soma
//   - SUB  : subtração
//   - AND  : operação lógica E
//   - OR   : operação lógica OU
//   - SLT  : set less than (comparação com sinal)
//
// Além disso, gera a flag ZERO, usada em instruções de branch
// como o BEQ.

module alu (
    input  logic [31:0] src_a,
    input  logic [31:0] src_b,
    input  logic [2:0]  alu_ctrl,
    output logic [31:0] alu_result,
    output logic        zero
);

    always_comb begin
        alu_result = 32'b0;
        case (alu_ctrl)
            3'b000: alu_result = src_a + src_b;
            3'b001: alu_result = src_a - src_b;
            3'b010: alu_result = src_a & src_b;
            3'b011: alu_result = src_a | src_b;
            3'b101: alu_result = ($signed(src_a) < $signed(src_b));
            default: alu_result = 32'b0;
        endcase
    end

    assign zero = (alu_result == 32'b0);

endmodule
