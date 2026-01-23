// ==========================================================
// Module: extend
// Função: Gerar e estender o campo imediato das instruções
//         RISC-V para 32 bits, conforme o tipo da instrução.
// ==========================================================

module extend (
    input  logic [31:7] instr,
    input  logic [1:0]  imm_src,
    output logic [31:0] imm_ext
);

    always_comb begin
        case (imm_src)
            2'b00: imm_ext = {{20{instr[31]}}, instr[31:20]};
            2'b01: imm_ext = {{20{instr[31]}}, instr[31:25], instr[11:7]};
            2'b10: imm_ext = {{19{instr[31]}}, instr[7], instr[30:25], instr[11:8], 1'b0};
            default: imm_ext = 32'b0;
        endcase
    end

endmodule
