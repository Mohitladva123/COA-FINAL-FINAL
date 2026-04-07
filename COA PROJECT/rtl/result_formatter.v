module result_formatter (
    input  wire       rst,
    input  wire [7:0] result,
    input  wire       div_by_zero,
    input  wire       overflow,
    input  wire [1:0] op_sel,
    output reg  [3:0] digit3,
    output reg  [3:0] digit2,
    output reg  [3:0] digit1,
    output reg  [3:0] digit0,
    output reg        decimal_point
);
    reg [7:0] display_val;
    reg [3:0] tens;
    reg [3:0] ones;
    
    // Division formatting variables
    reg [3:0] integer_part;
    reg [3:0] fractional_part;

    always @(*) begin
        display_val = result;
        tens        = 4'd0;
        ones        = 4'd0;
        decimal_point = 1'b0;

        if (rst) begin
            digit3 = 4'h0;
            digit2 = 4'h0;
            digit0 = 4'h0;
            digit1 = 4'h0;
            decimal_point = 1'b0;
        end else if (div_by_zero) begin
            // Show "00" on reset/error-safe path, status LEDs indicate fault.
            digit3 = 4'h0;
            digit2 = 4'h0;
            digit1 = 4'h0;
            digit0 = 4'h0;
            decimal_point = 1'b0;
        end else begin
            // Handle division with decimal precision
            if (op_sel == 2'b11) begin
                // Division: result is scaled by 10, split into integer and fractional parts
                if (display_val > 8'd99) begin
                    display_val = 8'd99;  // Cap at 9.9
                end
                
                integer_part = display_val / 8'd10;
                fractional_part = display_val % 8'd10;
                
                digit3 = 4'h0;
                digit2 = overflow ? 4'h1 : 4'h0;
                digit1 = integer_part;
                digit0 = fractional_part;
                decimal_point = 1'b1;  // Show decimal point between digit1 and digit0
            end else begin
                // Other operations: regular two-digit decimal formatting
                if (display_val > 8'd99) begin
                    display_val = 8'd99;
                end
                tens = display_val / 8'd10;
                ones = display_val % 8'd10;

                digit3 = 4'h0;
                digit2 = overflow ? 4'h1 : 4'h0;
                digit1 = tens;
                digit0 = ones;
                decimal_point = 1'b0;
            end
        end
    end
endmodule
