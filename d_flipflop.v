// D Flip-Flop with asynchronous reset
module d_flipflop(
  input clk,
  input reset,
  input d,
  output reg q,
  output q_bar
);

  // Complementary output
  assign q_bar = ~q;

  // D Flip-Flop operation
  always @(posedge clk or posedge reset) begin
    if (reset)
      q <= 0;
    else
      q <= d;
  end

endmodule