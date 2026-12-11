// D flip-flop with asynchronous, active-high reset (Appendix 1)
module dff(
    input  d,
    input  clk,
    input  rst,
    output reg q
);
    initial begin
        q <= 1'b0;
    end

    always @(posedge clk, posedge rst) begin
        if (rst)
            q <= 1'b0;
        else
            q <= d;
    end
endmodule
