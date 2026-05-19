`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.08.2025 13:01:56
// Design Name: 
// Module Name: Registers
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Registers(
    input clk,rst,regwrite,
    input [4:0] ra_1,
    input [4:0]ra_2,
    input [4:0]wr,// read register 1, read register 2, write register(address)
    input [31:0] wr_data,
    output [31:0] rd_1,rd_2// read data1, read data 2;//ie two read and 1 write simultaniously 
    );
    
   reg [31:0] Register [31:0];

    always @ (*)
    begin
        if(regwrite & (wr != 5'h00))
            Register[wr] <= wr_data;
    end

    assign rd_1 = (rst==1'b0) ? 32'd0 : Register[ra_1];
    assign rd_2 = (rst==1'b0) ? 32'd0 : Register[ra_2];

    initial begin
        Register[0] = 32'h00000000;
    end    
endmodule
