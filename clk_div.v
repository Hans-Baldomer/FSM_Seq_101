/*===================================================================================
                                   Clock Divider
=====================================================================================
Description:
 This module takes a high-frequency input clock (clk_in) and divides it down to a 
 lower frequency. By default, it divides a 50MHz input clock down to 1s clock period
 toggling the outputs every 25,000,000 ticks.

Design Engineer:
 Hans Noe Baldomer

Date:
7 Apr. 2026
--------------------------------------------------------------------------------------*/
module  clk_div(clk_out,clk_led,clk_in);
 //ports
 input clk_in;
 output reg clk_out = 1'b0;
 output reg clk_led = 1'b0;

 // Division Factor
 parameter integer FREQ_IN = 50_000_000;            // 50MHz
 parameter integer PERIOD_OUT = 1;                  // 1s
 localparam integer TICKS = (FREQ_IN*PERIOD_OUT)/2; // Number of ticks every second

 // Clock Generator
 integer tick_cnt = 0;
 
 // Clock Genertor
 /*parameter integer TICKS_500MS = 75_000_000; // no. of ticks per 1.5s
 reg [24:0] tick_cnt = 25'b0; // count 0..24_999_999*/
 
 always@(posedge clk_in) begin
    if(tick_cnt == TICKS-1) begin 
       clk_out <= ~clk_out; // toggle output 
       clk_led <= ~clk_led; // toggle led
       tick_cnt <= 25'b0;   // reset tick counter
    end
    
    else tick_cnt <= tick_cnt + 25'b1; // increment tick counter
 
 end


endmodule