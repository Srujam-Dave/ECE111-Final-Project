module mem #(parameter size = 8)
(
   input                clk,
   input                wr,
   input        [9:0]   addr,
   input        [size-1:0] d_i,   
   output logic [size-1:0] d_o);
 
   logic [size-1:0] mem [1023:0];
 
   always @ (posedge clk) begin
      if (wr)
         mem[addr] <= d_i;
      d_o <= mem[addr];
   end
 
endmodule