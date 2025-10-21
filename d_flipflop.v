// D Flip-Flop module
module d_flipflop (
  input clk,
  input reset,
  input d,
  output reg q,
  output wire q_n
);

  // Assign inverted output
  assign q_n = ~q;

  // D Flip-Flop logic
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;  // Reset output to 0
    else
      q <= d;  // Store input value
  end

endmodule