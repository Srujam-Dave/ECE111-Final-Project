/* For our constraint length = 3, there will be 2**3 = 8
of these, but unlike ACS, not all are identical. 
*/
											   
module bmc #(parameter mid_bit = 0)				  // branch metric computation
(
   input    [1:0] rx_pair,
   output   [1:0] path_0_bmc,
   output   [1:0] path_1_bmc);

/* Fill in the guts per BMC instructions
*/
   logic temp00 = rx_pair[0];
   logic temp01 = mid_bit ? !rx_pair[1] : rx_pair[1];
   logic temp10 = !rx_pair[0];
   logic temp11 = mid_bit ? rx_pair[1] : !rx_pair[1];

   path_0_bmc = {temp00 & temp01, temp00 ^ temp01};
   path_1_bmc = {temp10 & temp11, temp10 ^ temp11};

endmodule