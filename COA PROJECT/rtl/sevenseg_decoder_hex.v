module sevenseg_decoder_hex (
    input  wire [3:0] hex,
    input  wire       decimal_point,
    output reg  [6:0] seg
);
    always @(*) begin
        case (hex)
            // Active-low common-anode: 0 = segment ON, 1 = segment OFF
            // Segment mapping: seg[6]=g, seg[5]=f, seg[4]=e, seg[3]=d, seg[2]=c, seg[1]=b, seg[0]=a
            4'h0: seg = decimal_point ? 7'b1000000 : 7'b1100000; // 0: a,b,c,d,e,f ON (g OFF)
            4'h1: seg = decimal_point ? 7'b1111100 : 7'b1111100; // 1: b,c ON (a,d,e,f,g OFF)
            4'h2: seg = decimal_point ? 7'b1010010 : 7'b1010010; // 2: a,b,d,e,g ON (c,f OFF)
            4'h3: seg = decimal_point ? 7'b1010110 : 7'b1010110; // 3: a,b,c,d,g ON (e,f OFF)
            4'h4: seg = decimal_point ? 7'b1100110 : 7'b1100110; // 4: b,c,f,g ON (a,d,e OFF)
            4'h5: seg = decimal_point ? 7'b1000110 : 7'b1000110; // 5: a,c,d,f,g ON (b,e OFF)
            4'h6: seg = decimal_point ? 7'b1000010 : 7'b1000010; // 6: a,c,d,e,f,g ON (b OFF)
            4'h7: seg = decimal_point ? 7'b1111100 : 7'b1111100; // 7: a,b,c ON (d,e,f,g OFF)
            4'h8: seg = decimal_point ? 7'b1000000 : 7'b1000000; // 8: a,b,c,d,e,f,g ON
            4'h9: seg = decimal_point ? 7'b1000110 : 7'b1000110; // 9: a,b,c,d,f,g ON (e OFF)
            4'hA: seg = decimal_point ? 7'b1000110 : 7'b1000110; // A: a,b,c,e,f,g ON (d OFF)
            4'hB: seg = decimal_point ? 7'b1100010 : 7'b1100010; // B: c,d,e,f,g ON (a,b OFF)
            4'hC: seg = decimal_point ? 7'b1011000 : 7'b1011000; // C: a,d,e,f ON (b,c,g OFF)
            4'hD: seg = decimal_point ? 7'b1100110 : 7'b1100110; // D: b,c,d,e,g ON (a,f OFF)
            4'hE: seg = decimal_point ? 7'b1000010 : 7'b1000010; // E: a,d,e,f,g ON (b,c OFF)
            4'hF: seg = decimal_point ? 7'b1000110 : 7'b1000110; // F: a,e,f,g ON (b,c,d OFF)
            default: seg = decimal_point ? 7'b1111111 : 7'b1111111; // All OFF
        endcase
    end
endmodule
