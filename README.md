# Group number 10

# Group memebr names: Razma and Allan

# Summry:

For our final project, we built a stopwatch and a timer in  
Verilog that run on the Basys3 board and show the count on the seven-segment  
display. The stopwatch counts up from 0 to 59 and then starts over at 0, and  
the timer counts down from a number we set with the switches and stops at 0. We  
weren't allowed to use + or -, so we built everything from basic parts: flip-flops  
to store the count, full adders to make the stopwatch count up, muxes to choose between  
options, and logic gates to check for 59 and 0. For the timer, we didn't use subtraction  
at all. We used the pattern from the handout where a bit flips whenever all the bits  
below it are 0. In the top module, sw[0] picks between stopwatch and timer, sw[1] runs  
or pauses it, and sw[2] loads the timer value from sw[15:10]. The LEDs show both counts  
and the display shows whichever mode is selected. We also fixed some bugs in the starter  
code, like the 6d'1 typo, state being declared as a wire instead of a reg, and the count  
wire being used before it was declared. Our design passed all 9 tests in the testbench.

# Question that TA asked us during the design process:

# How would our stopwatch and timer design be different if we used a demux (demultiplexer), and where would it fit?

A mux and a demux do opposite jobs. A mux takes several inputs and picks  
one to send out, and a demux takes one input and sends it to one of several  
outputs. We used a mux for the display: the stopwatch count and the timer  
count both want to go to the seven-segment display, and the mode switch pick  
 which one gets shown. A demux fits at the run switch, because we have one  
 run signal, sw[1], but two counters that need an enable. A 1-to-2 demux  
 would send the run signal to the stopwatch when mode = 0 or to the timer  
 when mode = 1, and the counter that isn't selected gets a 0, so it stays paused
