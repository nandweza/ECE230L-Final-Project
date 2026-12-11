module stopwatch(
    input        clk,
    input        rst,
    input        en,
    output [5:0] state
);

    wire [5:0] sum;
    wire [5:0] carry;

    full_adder fa0 (.a(state[0]), .b(1'b0), .cin(en),       .sum(sum[0]), .cout(carry[0]));
    full_adder fa1 (.a(state[1]), .b(1'b0), .cin(carry[0]), .sum(sum[1]), .cout(carry[1]));
    full_adder fa2 (.a(state[2]), .b(1'b0), .cin(carry[1]), .sum(sum[2]), .cout(carry[2]));
    full_adder fa3 (.a(state[3]), .b(1'b0), .cin(carry[2]), .sum(sum[3]), .cout(carry[3]));
    full_adder fa4 (.a(state[4]), .b(1'b0), .cin(carry[3]), .sum(sum[4]), .cout(carry[4]));
    full_adder fa5 (.a(state[5]), .b(1'b0), .cin(carry[4]), .sum(sum[5]), .cout(carry[5]));

    wire is_59;
    assign is_59 = state[5] & state[4] & state[3] & ~state[2] & state[1] & state[0];

    wire wrap;
    wire [5:0] next_state;

    assign wrap = en & is_59;
    mux2 wrap_mux (.sel(wrap), .in0(sum), .in1(6'd0), .out(next_state));

    dff ff0 (.d(next_state[0]), .clk(clk), .rst(rst), .q(state[0]));
    dff ff1 (.d(next_state[1]), .clk(clk), .rst(rst), .q(state[1]));
    dff ff2 (.d(next_state[2]), .clk(clk), .rst(rst), .q(state[2]));
    dff ff3 (.d(next_state[3]), .clk(clk), .rst(rst), .q(state[3]));
    dff ff4 (.d(next_state[4]), .clk(clk), .rst(rst), .q(state[4]));
    dff ff5 (.d(next_state[5]), .clk(clk), .rst(rst), .q(state[5]));

endmodule
