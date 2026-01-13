module lab2_1 (
    input  [17:0] SW,     
    input CLOCK_50,
    output [8:0]  LEDG,   
    output [17:0] LEDR    
);
    assign LEDR = SW;
    wire rst_n = SW[0];
    wire d     = SW[1];
    wire q,clk;
    CLK_generator(CLOCK_50, clk);
    assign LEDG[8] = clk;
	
    D_flipflop dff_inst (
        .clk(clk),
        .rst_n(rst_n),
        .d(d),
        .q(q)
    );
    assign LEDG[0] = q;
endmodule

  module D_flipflop (
  input clk, rst_n,
  input d,
  output reg q
  );
  
  always@(posedge clk or negedge rst_n) begin
    if(!rst_n) q <= 0;
    else       q <= d;
  end
  
endmodule

module CLK_generator(
    input  wire origin_CLK,   // 50 MHz input clock
    output reg  clk           // 1 Hz output clock
);
    reg [99:0] counter = 100'd0;

    always @(posedge origin_CLK) begin
        counter <= counter + 1'd1;
        if (counter == 100'd99_999_999) begin
            counter <= 100'd0;
            clk <= ~clk;
        end
    end

endmodule
