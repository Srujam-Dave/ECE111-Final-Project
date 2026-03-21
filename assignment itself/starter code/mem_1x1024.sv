
module mem_disp					(
   input                  clk,
   input                  wr,	 // write enable
   input         [9:0]    addr,
   input                  d_i,		// data
   output logic           d_o);

   logic[7:0] mem[1023:0];

   always @ (posedge clk) begin
      if (wr) begin 
         mem[addr] = d_i;
      end

      d_o = mem[addr];
   end
endmodule
