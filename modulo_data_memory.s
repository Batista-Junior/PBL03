// ==========================================================
// Module: data_memory
// Função: Implementar a memória de dados para
//         instruções lw e sw (Single Cycle).
// ==========================================================

module data_memory (
    input  logic        clk,
    input  logic        mem_write,
    input  logic [31:0] addr,
    input  logic [31:0] write_data,
    output logic [31:0] read_data
);

    logic [31:0] mem [0:1023];

    initial begin
        integer i;
        for (i = 0; i < 1024; i = i + 1)
            mem[i] = 32'b0;
    end

    assign read_data = mem[addr[11:2]];

    always_ff @(posedge clk) begin
        if (mem_write)
            mem[addr[11:2]] <= write_data;
    end

endmodule
