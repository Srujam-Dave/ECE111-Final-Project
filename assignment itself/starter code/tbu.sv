module tbu
(
   input       clk,
   input       rst,
   input       enable,
   input       selection,
   input [7:0] d_in_0,
   input [7:0] d_in_1,
   output logic  d_o,
   output logic  wr_en);
  
   logic         d_o_reg;
   logic         wr_en_reg;
   
   logic   [2:0] pstate;
   logic   [2:0] nstate;

   logic         selection_buf;

   always @(posedge clk) begin
      selection_buf  <= selection;
      wr_en          <= wr_en_reg;
      d_o            <= d_o_reg;
   end

   always @(posedge clk, negedge rst) begin
      if (!rst)
         pstate <= 3'b000;

     else if (enable && selection_buf && !selection)
         pstate <= nstate;
      else if (enable)
         pstate <= nstate;
      else
         pstate <= 3'b000;
   end
  
   logic sel_bit;

  always_comb begin
      sel_bit = selection_buf ? d_in_1[pstate] : d_in_0[pstate];

      nstate[2] = pstate[1];
      nstate[1] = pstate[0];
      nstate[0] = sel_bit ^ pstate[0] ^ pstate[2];

      d_o_reg   = sel_bit;

      wr_en_reg = enable;
   end

endmodule