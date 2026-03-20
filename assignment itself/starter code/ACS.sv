module ACS		                        // add-compare-select
(  input       path_0_valid,
   input       path_1_valid,
   input [1:0] path_0_bmc,	            // branch metric computation
   input [1:0] path_1_bmc,				
   input [7:0] path_0_pmc,				// path metric computation
   input [7:0] path_1_pmc,

   output logic        selection,
   output logic        valid_o,
   output logic     [7:0] path_cost);  

   wire  [7:0] path_cost_0;			   // branch metric + path metric
   wire  [7:0] path_cost_1;

/* Fill in the guts per ACS instructions
*/
        assign path_cost_0=path_0_bmc+path_0_pmc;
        assign path_cost_1= path_1_bmc+path_1_pmc;
    always_comb begin
        if(!path_0_valid && !path_1_valid) begin 
            valid_o=0;
            selection=0;
            path_cost=0;
        end
        else if(path_0_valid && path_1_valid) begin
            valid_o=1;
            selection=(path_cost_0 > path_cost_1)? 1:0;
            path_cost=(path_cost_0 > path_cost_1)? path_cost_1: path_cost_0;
        end
        else begin
            selection= path_0_valid? 0:1;
            path_cost=path_0_valid? path_cost_0: path_cost_1;
            valid_o=1;
        end
    end

endmodule
