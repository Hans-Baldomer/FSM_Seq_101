/*=========================================================
			SEQUENCE 101
===========================================================
Description:
	This Moore FSM detects the non-overlapping sequence 101,
	assuming the input stream arrives LSB-first.

Design Engineer:
	Hans Noe Baldomer

Date:
31 Mar 2026
-----------------------------------------------------------*/

module seq_101 (out,clk_led,clk_out,state,in,clk50,rst_n);
// Ports
	input 		        in;
	input			clk50;
	input 			rst_n;
	output reg 		out;
	output reg [1:0] 	state;
        output reg              clk_led;
        output reg              clk_out;	
	
//1s clock @50MHz
 parameter integer TICKS_500MS = 150_000_000; // 3 seconds 
 reg [24:0] tick_cnt = 25'b0; // count 0..24_999_999

 always@(posedge clk50) begin
    if (tick_cnt==TICKS_500MS-1)begin
         clk_out <= ~clk_out;
         clk_led <= ~clk_led;
         tick_cnt <= 25'b0;
    end
    else tick_cnt <= tick_cnt + 25'b1;

 end 

// State Assignment
	parameter [1:0] S0 = 2'b00;
	parameter [1:0] S1 = 2'b01;
	parameter [1:0] S2 = 2'b10;
	parameter [1:0] S3 = 2'b11;
	reg [1:0] nxt;
	reg [1:0] pre;
	
// Input Block
	always @ (in, pre) begin
		case(pre)
			S0: nxt = in ? S1:S0;
			S1: nxt = in ? S1:S2;
			S2: nxt = in ? S3:S0;
			S3: nxt = in ? S1:S0;
			default: nxt = S0;
		endcase
	end
	
// Sequential Block
	always @ (posedge clk50, negedge rst_n) begin
		if (!rst_n) pre <= S0;
		else pre <= nxt;
	end

// Output Block
	always @ (pre) begin
		case (pre)
			S0: begin
			out = 0;
			state = S0;
		end
			S1: begin
			out = 0;
			state = S1;
		end
			S2: begin
			out = 0;
			state = S2;
		end
			S3: begin
			out = 1;
			state = S3;
		end
			default: begin
			out = 0; state = S0;
		end
		endcase
	end
	
endmodule 