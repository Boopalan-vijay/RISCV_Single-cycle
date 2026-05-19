module Data_Memory(
    input              clk,
    input              rst,
    input      [31:0]  Address,     // byte address
    input      [31:0]  Write_data,
    input              Mem_write,
    output reg [31:0]  Read_data_out
    );

    integer i;
    reg [31:0] Mem [0:63];   // 64 words

    // helper: word index (Address is byte address; convert to word index)
    wire [5:0] word_index = Address[7:2]; // use bits [7:2] if addressable 64 words (64*4=256 bytes)
    // If memory smaller/larger, adjust indexing width accordingly. For 64 entries, 6 bits (0..63).

   
    always @(*) begin
        if (rst) begin
            for (i = 0; i < 64; i = i + 1) begin
                Mem[i] <= 32'b0;
            end
        end 
        else 
            begin
                if (Mem_write) begin
                    Mem[word_index] <= Write_data;
            end
                else if (~Mem_write) begin   
                    Read_data_out = Mem[word_index];
                end
        end
    end

    


endmodule
