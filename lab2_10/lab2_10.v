module lab2_10(
    input  [17:0] SW,
    input         CLOCK_50,
    output [8:0]  LEDG,
    output [17:0] LEDR
);
    // pass switches to red LEDs
    assign LEDG[7:6] = SW[17:16];
    assign LEDG[0] = ~SW[15];
    wire t_clk;
    CLK_generator clkgen (
        .origin_CLK (CLOCK_50),
        .clk        (t_clk)
    );
   
    universal_shift_reg(
        .clk   (t_clk),
        .rst_n (SW[15]),          // use ~SW[15] for active-low rst_n; remove ~ if SW[15] is already active-low
        .select(SW[17:16]),
        .p_din (SW[14:0]),
        .p_dout(LEDR[15:0])
    );

    // map shift register output into LEDG and show clock on LEDG[8]
    assign LEDG[8] = t_clk;
endmodule


// parameterized universal shift register
// Replace only this module in your project (keep top-level and CLK_generator unchanged)
module universal_shift_reg       // N is the width (number of bits)
(
    input              clk,
    input              rst_n,      // treated here as synchronous load-enable (1 => load p_din)
    input      [1:0]   select,     // select operation
    input      [14:0] p_din,      // parallel data in (N bits)
    output reg [15:0] p_dout      // parallel data out (N bits)
);
	reg [15:0] p_dout_hold;
	initial begin p_dout = 0; p_dout_hold=0; end
    always @(posedge clk or negedge rst_n) begin
    
        if(!rst_n) begin
			p_dout<={1'b0,p_din};
			p_dout_hold<=p_dout;
		end
        else begin
            case (select)
                2'b00: p_dout <= p_dout_hold[15:0];       // rotate-right (default)
                2'b01: p_dout <= {p_dout_hold[0], p_dout_hold[15:1] };        // rotate-right
                2'b10: p_dout <= {p_dout_hold[14:0], p_dout_hold[15]};     // rotate-left
				2'b11: begin
				p_dout_hold<=p_dout;
				p_dout <= clk ? 16'b0000000000000000 : p_dout_hold[15:0];
				end
            endcase
        end
    end
endmodule



// CLK_generator (kept numeric constant style from your original)
module CLK_generator(
    input  wire origin_CLK,   // 50 MHz input clock
    output reg  clk           // ~1 Hz output clock
);
    reg [99:0] counter = 100'd0;
    initial clk = 1'b0;

    always @(posedge origin_CLK) begin
        counter <= counter + 100'd1;
        if (counter == 100'd99_999_999) begin
            counter <= 100'd0;
            clk <= ~clk;
        end
    end
endmodule
