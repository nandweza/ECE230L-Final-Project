module top
(
    input clk,           // 100 MHz
    input btnC,          // reset
    input [15:0] sw,     // switches
    output [15:0] led,    //LEDs
    output [3:0] an,     //Outputs for 7-segment display
    output [6:0] seg     //Outputs for 7-segment display
);

// "count" must be declared as 6 bits BEFORE it is used below.
// Otherwise Verilog creates an implicit 1-bit wire at its first use.
wire [5:0] count;

/******** DO NOT MODIFY ********/
wire clk_1Hz;       //Generate Internal 1Hz Clock
wire btnC_1Hz;     //Stretch load signal

//If running simulation, output clock frequency is 100MHz, else 1Hz
`ifndef SYNTHESIS
    assign clk_1Hz = clk;
`else
    clk_div #(.INPUT_FREQ(100_000_000), .OUTPUT_FREQ(1)) clk_div_1Hz
    (.iclk(clk) , .rst(btnC) , .oclk(clk_1Hz));
`endif

// Check stopwatch/timer frequency
initial begin
`ifndef SYNTHESIS
    $display("Stopwatch/Timer Frequency set to 100MHz");
`else
    $display("Stopwatch/Timer Frequency set to 1Hz");
`endif
end

//Seven Segment Display Interface
seven_segment_inf seven_segment_inf_inst (.clk(clk), .rst(btnC), .count(count) , .anode(an), .segs(seg));
/********************************/

/******** CONTROL SIGNALS ********/
wire mode   = sw[0];        // 0 = stopwatch, 1 = timer
wire run    = sw[1];        // 0 = pause (circuit holds its state), 1 = run
wire load   = sw[2];        // 1 = load value from load_value into timer counter
wire [5:0] load_value = sw[15:10];      //Set Timer Value (Value to load in timer)

// Each counter only runs when run = 1 AND its mode is selected
wire sw_en  = run & ~mode;  // stopwatch enable
wire tm_en  = run &  mode;  // timer enable

wire [5:0] stopwatch_state;
wire [5:0] timer_state;

/******** STOPWATCH & TIMER ********/
//Stopwatch Module Instance
stopwatch stopwatch_inst (
    .clk   (clk_1Hz),
    .rst   (btnC),
    .en    (sw_en),
    .state (stopwatch_state)
);

//Timer Module Instance
timer timer_inst (
    .clk        (clk_1Hz),
    .rst        (btnC),
    .en         (tm_en),
    .load       (load),
    .load_value (load_value),
    .state      (timer_state)
);

/******** DISPLAY SELECT ********/
// Seven-segment display shows timer in timer mode, stopwatch otherwise
mux2 display_mux (.sel(mode), .in0(stopwatch_state), .in1(timer_state), .out(count));

/******** LEDs ********/
assign led[15:10] = timer_state;       // timer value
assign led[9]     = 1'b0;              // unused
assign led[8:3]   = stopwatch_state;   // stopwatch value
assign led[2:0]   = 3'b000;            // unused

endmodule
