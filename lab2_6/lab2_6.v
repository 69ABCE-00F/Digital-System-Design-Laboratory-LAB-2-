module lab2_6(
    input  [17:0] SW,     
    input         CLOCK_50,
    output [8:0]  LEDG,   
    output [17:0] LEDR    
);
    assign LEDR = SW;
    wire rst_n = SW[0];    // active-low reset
    wire s     = SW[1];    // direction selector: s=1 -> up, s=0 -> down

    // internal nets
    wire clk;              // slow clock from divider
    wire [7:0] cnt;        // 8-bit synchronous counter output

    // instantiate clock divider (50 MHz -> ~1 Hz)
    CLK_generator clkgen (
        .origin_CLK (CLOCK_50),
        .clk        (clk)
    );

    // instantiate synchronous counter (8-bit)
    synchronous_counter counter_inst (
        .clk   (clk),
        .rst_n (rst_n),
        .sel    (s),     // s=1 -> count up; s=0 -> count down
        .cnt   (cnt)
    );

    // drive green LEDs: LEDG[8] = slow clock, LEDG[7:0] = counter (MSB..LSB)
    assign LEDG[8]   = clk;
    assign LEDG[7:0] = cnt;

endmodule


module CLK_generator(
    input  wire origin_CLK,   // 50 MHz input clock
    output reg  clk           // ~1 Hz output clock
);
    // 100,000,000 requires 27 bits (2^27 = 134,217,728)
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

// 1-bit full adder (fixed)
module full_adder1 (
    input  a, b, cin,
    output sum, cout
);
    wire axb;
    wire ab;
    wire axb_cin;

    xor (axb, a, b);
    xor (sum, axb, cin);
    and (ab, a, b);
    and (axb_cin, axb, cin);
    or  (cout, ab, axb_cin);
endmodule

// 4-bit ripple adder (structural)
module adder4 (
    input  [3:0] a,
    input  [3:0] b,
    input        cin,
    output [3:0] sum,
    output       cout
);
    wire c1, c2, c3;
    full_adder1 fa0 (.a(a[0]), .b(b[0]), .cin(cin), .sum(sum[0]), .cout(c1));
    full_adder1 fa1 (.a(a[1]), .b(b[1]), .cin(c1),  .sum(sum[1]), .cout(c2));
    full_adder1 fa2 (.a(a[2]), .b(b[2]), .cin(c2),  .sum(sum[2]), .cout(c3));
    full_adder1 fa3 (.a(a[3]), .b(b[3]), .cin(c3),  .sum(sum[3]), .cout(cout));
endmodule

// 4-bit 2-to-1 mux
module mux2_4 (
    input  [3:0] a,
    input  [3:0] b,
    input        sel,
    output [3:0] y
);
    assign y = sel ? b : a;
endmodule

// 4-bit synchronous register with active-low reset
module reg4_sync (
    input         clk,
    input         rst_n,
    input  [3:0]  d,
    output reg [3:0] q
);
    always @(posedge clk) begin
        if (!rst_n) q <= 4'b0000;
        else        q <= d;
    end
endmodule

// Top-level 4-bit structural synchronous counter
module synchronous_counter (
    input         clk,
    input         rst_n,
    input         sel,   // sel=1 -> up; sel=0 -> down
    output [3:0]  cnt
);
    wire [3:0] q;
    wire [3:0] up, down;
    wire dummy;

    // up = q + 1
    adder4 add_up (.a(q), .b(4'b0001), .cin(1'b0), .sum(up), .cout(dummy));

    // down = q - 1  implemented as q + 4'b1111
    adder4 add_down (.a(q), .b(4'b1111), .cin(1'b0), .sum(down), .cout(dummy));

    // select next
    wire [3:0] next;
    mux2_4 sel_mux (.a(down), .b(up), .sel(sel), .y(next));

    // register
    reg4_sync regq (.clk(clk), .rst_n(rst_n), .d(next), .q(q));

    assign cnt = q;
endmodule