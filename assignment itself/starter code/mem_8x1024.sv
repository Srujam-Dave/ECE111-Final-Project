/*make the data path K bits wide for mem_Kx1024
   K=8 for module mem, K=1 for module mem_disp */ 
module mem					(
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
/*
   write synchronously to memory core if enabled
   read synchronously at all times (equiv. to DFF at mem data out)
*/      
endmodule
