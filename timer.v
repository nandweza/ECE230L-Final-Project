module timer(
    input        clk,
    input        rst,
    input        en,
    input        load,
    input  [5:0] load_value,
    output [5:0] state
);

    wire [5:0] borrow;
    wire [5:0] dec;

    assign borrow[0] = 1'b1;
    assign borrow[1] = borrow[0] & ~state[0];
    assign borrow[2] = borrow[1] & ~state[1];
    assign borrow[3] = borrow[2] & ~state[2];
    assign borrow[4] = borrow[3] & ~state[3];
    assign borrow[5] = borrow[4] & ~state[4];

    assign dec = state ^ borrow;

    wire is_zero;
    assign is_zero = ~(state[5] | state[4] | state[3] | state[2] | state[1] | state[0]);

    wire count_en;
    wire [5:0] count_next;
    wire [5:0] next_state;

    assign count_en = en & ~is_zero;

    mux2 count_mux (.sel(count_en), .in0(state),      .in1(dec),        .out(count_next));
    mux2 load_mux  (.sel(load),     .in0(count_next), .in1(load_value), .out(next_state));

    dff ff0 (.d(next_state[0]), .clk(clk), .rst(rst), .q(state[0]));
    dff ff1 (.d(next_state[1]), .clk(clk), .rst(rst), .q(state[1]));
    dff ff2 (.d(next_state[2]), .clk(clk), .rst(rst), .q(state[2]));
    dff ff3 (.d(next_state[3]), .clk(clk), .rst(rst), .q(state[3]));
    dff ff4 (.d(next_state[4]), .clk(clk), .rst(rst), .q(state[4]));
    dff ff5 (.d(next_state[5]), .clk(clk), .rst(rst), .q(state[5]));

endmodule
