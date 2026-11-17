`ifndef _SPADE_RING_RING_BUFFER_V_
`define _SPADE_RING_RING_BUFFER_V_

// Must have started defining _RING_BUFFER_SV_!
`_RING_BUFFER_SV_
// Key macro must be defined!
`_SPADE_RING_RING_BUFFER_V_KEY_
`undef _SPADE_RING_RING_BUFFER_V_KEY_

`ifdef COCOTB_SIM
    `define COCOTB_CODE(name) \
        string __top_module; \
        string __vcd_file; \
        initial begin \
            if ($value$plusargs("TOP_MODULE=%s", __top_module) && __top_module == `"name`" && $value$plusargs("VCD_FILENAME=%s", __vcd_file)) begin \
                $dumpfile (__vcd_file); \
                $dumpvars (0, \name ); \
            end \
        end
`else
    `define COCOTB_CODE(name)
`endif


module \std::cdc::sync2[2022]  (
        input clk_i,
        input input_i,
        output output__
    );
    `COCOTB_CODE( std::cdc::sync2[2022] )
    logic \clk ;
    assign \clk  = clk_i;
    logic \input ;
    assign \input  = input_i;
    (* src = "<compiler dir>/stdlib/cdc.spade:14,14" *)
    reg \sync1 ;
    (* src = "<compiler dir>/stdlib/cdc.spade:15,14" *)
    reg \sync2 ;
    always @(posedge \clk ) begin
        \sync1  <= \input ;
    end
    always @(posedge \clk ) begin
        \sync2  <= \sync1 ;
    end
    assign output__ = \sync2 ;
endmodule


module \std::cdc::sync2_bool  (
        input clk_i,
        input input_i,
        output output__
    );
    `COCOTB_CODE( std::cdc::sync2_bool )
    logic \clk ;
    assign \clk  = clk_i;
    logic \input ;
    assign \input  = input_i;
    (* src = "<compiler dir>/stdlib/cdc.spade:31,14" *)
    logic _e_496;
    (* src = "<compiler dir>/stdlib/cdc.spade:31,14" *)

    \std::cdc::sync2[2022]  \sync2_0 (.clk_i(\clk ), .input_i(\input ), .output__(_e_496));
    assign output__ = _e_496;
endmodule


module \std::conv::tri_to_bool  (
        input t_i,
        output output__
    );
    `COCOTB_CODE( std::conv::tri_to_bool )
    logic \t ;
    assign \t  = t_i;
    (* src = "<compiler dir>/stdlib/conv.spade:80,5" *)
    logic _e_786;
    (* src = "<compiler dir>/stdlib/conv.spade:80,5" *)

    \std::conv::impl#13::as_bool  \as_bool_0 (.self_i(\t ), .output__(_e_786));
    assign output__ = _e_786;
endmodule


module \std::default::default[2035]  (
        output[8:0] output__
    );
    `COCOTB_CODE( std::default::default[2035] )
    (* src = "<compiler dir>/stdlib/default.spade:78,5" *)
    logic[8:0] _e_1020;
    (* src = "<compiler dir>/stdlib/default.spade:78,5" *)

    \ring::impl#47::default  \default_0 (.output__(_e_1020));
    assign output__ = _e_1020;
endmodule


module \std::default::default[2030]  (
        output[179:0] output__
    );
    `COCOTB_CODE( std::default::default[2030] )
    (* src = "<compiler dir>/stdlib/default.spade:78,5" *)
    logic[179:0] _e_1020;
    (* src = "<compiler dir>/stdlib/default.spade:78,5" *)

    \ring::impl#48::default  \default_0 (.output__(_e_1020));
    assign output__ = _e_1020;
endmodule


module \std::io::rising_edge  (
        input clk_i,
        input value_i,
        output output__
    );
    `COCOTB_CODE( std::io::rising_edge )
    logic \clk ;
    assign \clk  = clk_i;
    logic \value ;
    assign \value  = value_i;
    (* src = "<compiler dir>/stdlib/io.spade:12,14" *)
    reg \old_value ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3123;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3122;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1028;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3135;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3136;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3134;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_1026;
    always @(posedge \clk ) begin
        \old_value  <= \value ;
    end
    assign _e_3123 = {\old_value };
    assign _e_3122 = ~_e_3123;
    assign _e_1028 = _e_3122;
    assign _e_3135 = {\value };
    assign _e_3136 = {_e_1028};
    assign _e_3134 = _e_3135 & _e_3136;
    assign _e_1026 = _e_3134;
    assign output__ = _e_1026;
endmodule


module \std::io::falling_edge  (
        input clk_i,
        input value_i,
        output output__
    );
    `COCOTB_CODE( std::io::falling_edge )
    logic \clk ;
    assign \clk  = clk_i;
    logic \value ;
    assign \value  = value_i;
    (* src = "<compiler dir>/stdlib/io.spade:27,14" *)
    reg \old_value ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3149;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3148;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1035;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3161;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3162;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3160;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_1034;
    always @(posedge \clk ) begin
        \old_value  <= \value ;
    end
    assign _e_3149 = {\value };
    assign _e_3148 = ~_e_3149;
    assign _e_1035 = _e_3148;
    assign _e_3161 = {_e_1035};
    assign _e_3162 = {\old_value };
    assign _e_3160 = _e_3161 & _e_3162;
    assign _e_1034 = _e_3160;
    assign output__ = _e_1034;
endmodule


module \ring::update_slot  (
        input[13:0] entry_i,
        input[4:0] address_i,
        input[8:0] value_i,
        input enable_i,
        output[8:0] output__
    );
    `COCOTB_CODE( ring::update_slot )
    logic[13:0] \entry ;
    assign \entry  = entry_i;
    logic[4:0] \address ;
    assign \address  = address_i;
    logic[8:0] \value ;
    assign \value  = value_i;
    logic \enable ;
    assign \enable  = enable_i;
    (* src = "src/main.spade:66,9" *)
    logic[8:0] \old ;
    (* src = "src/main.spade:66,9" *)
    logic[4:0] \index ;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_1873;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3181;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3182;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3180;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_1871;
    (* src = "src/main.spade:68,5" *)
    logic[8:0] _e_1870;
    assign \old  = \entry [13:5];
    assign \index  = \entry [4:0];
    assign _e_1873 = \index  == \address ;
    assign _e_3181 = {\enable };
    assign _e_3182 = {_e_1873};
    assign _e_3180 = _e_3181 & _e_3182;
    assign _e_1871 = _e_3180;
    assign _e_1870 = _e_1871 ? \value  : \old ;
    assign output__ = _e_1870;
endmodule


module \ring::ring_buffer  (
        input[1:0] seq,
        input[15:0] inputs,
        output[35:0] outputs
    );
    `COCOTB_CODE( ring::ring_buffer )
    logic[35:0] \outputs_mut ;
    assign outputs = \outputs_mut ;
    (* src = "src/main.spade:103,9" *)
    logic \clk ;
    (* src = "src/main.spade:103,9" *)
    logic \nrst ;
    (* src = "src/main.spade:104,9" *)
    logic[1:0] \op ;
    (* src = "src/main.spade:104,9" *)
    logic[8:0] \wtile ;
    (* src = "src/main.spade:104,9" *)
    logic[4:0] \index ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3195;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3194;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic \rst ;
    localparam[1:0] _e_1895 = 1;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic \do_push ;
    localparam[1:0] _e_1899 = 2;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic \do_extend ;
    localparam[4:0] _e_1905 = 20;
    (* src = "<compiler dir>/core/ops.spade:500,9" *)
    logic _e_1903;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3225;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3226;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3224;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic \can_extend ;
    (* src = "<compiler dir>/core/ops.spade:387,28" *)
    logic _e_3239;
    (* src = "<compiler dir>/core/ops.spade:387,36" *)
    logic _e_3240;
    (* src = "<compiler dir>/core/ops.spade:387,9" *)
    logic _e_3238;
    (* src = "<compiler dir>/core/ops.spade:387,9" *)
    logic \write_enable ;
    (* src = "src/main.spade:117,21" *)
    logic[4:0] \next_head ;
    localparam[4:0] _e_1917 = 2;
    (* src = "src/main.spade:120,9" *)
    logic[4:0] _e_1919;
    (* src = "src/main.spade:119,14" *)
    reg[4:0] \head ;
    localparam[4:0] _e_1928 = 0;
    (* src = "src/main.spade:129,13" *)
    logic[4:0] _e_1933;
    (* src = "src/main.spade:128,9" *)
    logic[4:0] _e_1930;
    (* src = "src/main.spade:127,14" *)
    reg[4:0] \tail ;
    localparam[4:0] _e_1940 = 3;
    localparam[4:0] _e_1947 = 1;
    (* src = "<compiler dir>/core/ops.spade:675,9" *)
    logic[4:0] _e_1945;
    (* src = "src/main.spade:136,9" *)
    logic[4:0] _e_1942;
    (* src = "src/main.spade:135,14" *)
    reg[4:0] \len ;
    localparam[0:0] _e_1953 = 0;
    localparam[0:0] _e_1958 = 1;
    localparam[0:0] _e_1962 = 0;
    (* src = "src/main.spade:146,16" *)
    logic _e_1959;
    (* src = "src/main.spade:144,9" *)
    logic _e_1955;
    (* src = "src/main.spade:143,14" *)
    reg \prev ;
    localparam[4:0] _e_1966 = 0;
    localparam[4:0] _e_1967 = 1;
    localparam[4:0] _e_1968 = 2;
    localparam[4:0] _e_1969 = 3;
    localparam[4:0] _e_1970 = 4;
    localparam[4:0] _e_1971 = 5;
    localparam[4:0] _e_1972 = 6;
    localparam[4:0] _e_1973 = 7;
    localparam[4:0] _e_1974 = 8;
    localparam[4:0] _e_1975 = 9;
    localparam[4:0] _e_1976 = 10;
    localparam[4:0] _e_1977 = 11;
    localparam[4:0] _e_1978 = 12;
    localparam[4:0] _e_1979 = 13;
    localparam[4:0] _e_1980 = 14;
    localparam[4:0] _e_1981 = 15;
    localparam[4:0] _e_1982 = 16;
    localparam[4:0] _e_1983 = 17;
    localparam[4:0] _e_1984 = 18;
    localparam[4:0] _e_1985 = 19;
    (* src = "src/main.spade:153,34" *)
    logic[99:0] \indices ;
    (* src = "src/main.spade:160,48" *)
    logic[179:0] _e_1990;
    (* src = "src/main.spade:163,17" *)
    logic[179:0] _e_1996;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[179:0] _e_3253;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[89:0] \ll ;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[89:0] \lr ;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[99:0] _e_3255;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[49:0] \rl ;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[49:0] \rr ;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[89:0] _e_3315;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[44:0] ll_n1;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[44:0] lr_n1;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[49:0] _e_3317;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[24:0] rl_n1;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[24:0] rr_n1;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[44:0] _e_3405;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] ll_n2;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[26:0] lr_n2;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[24:0] _e_3407;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rl_n2;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[14:0] rr_n2;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_3522;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n3;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n3;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_3524;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n3;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n3;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_3660;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_3662;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_3659;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_3812;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_3814;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_3811;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] l_n1;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[26:0] _e_3952;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n4;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] lr_n4;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[14:0] _e_3954;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n4;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rr_n4;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_4090;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_4092;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_4089;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n2;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_4248;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n5;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n5;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_4250;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n5;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n5;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_4413;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_4415;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_4412;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n3;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_4592;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_4594;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_4591;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n1;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] r_n2;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[41:0] r_n3;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[69:0] l_n4;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[44:0] _e_4723;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] ll_n6;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[26:0] lr_n6;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[24:0] _e_4725;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rl_n6;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[14:0] rr_n6;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_4840;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n7;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n7;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_4842;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n7;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n7;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_4978;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_4980;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_4977;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n5;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_5130;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_5132;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_5129;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n4;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] l_n6;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[26:0] _e_5270;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n8;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] lr_n8;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[14:0] _e_5272;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n8;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rr_n8;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_5408;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_5410;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_5407;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n7;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_5566;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n9;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n9;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_5568;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n9;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n9;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_5731;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_5733;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_5730;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n8;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_5910;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_5912;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_5909;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n5;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] r_n6;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[41:0] r_n7;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[69:0] r_n8;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[139:0] l_n9;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[89:0] _e_6022;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[44:0] ll_n10;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[44:0] lr_n10;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[49:0] _e_6024;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[24:0] rl_n10;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[24:0] rr_n10;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[44:0] _e_6112;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] ll_n11;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[26:0] lr_n11;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[24:0] _e_6114;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rl_n11;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[14:0] rr_n11;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_6229;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n12;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n12;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_6231;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n12;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n12;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_6367;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_6369;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_6366;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n10;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_6519;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_6521;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_6518;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n9;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] l_n11;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[26:0] _e_6659;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n13;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] lr_n13;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[14:0] _e_6661;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n13;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rr_n13;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_6797;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_6799;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_6796;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n12;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_6955;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n14;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n14;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_6957;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n14;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n14;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_7120;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_7122;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_7119;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n13;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_7299;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_7301;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_7298;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n10;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] r_n11;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[41:0] r_n12;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[69:0] l_n14;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[44:0] _e_7430;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] ll_n15;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[26:0] lr_n15;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[24:0] _e_7432;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rl_n15;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[14:0] rr_n15;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_7547;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n16;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n16;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_7549;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n16;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n16;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_7685;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_7687;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_7684;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n15;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_7837;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_7839;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_7836;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n13;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] l_n16;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[26:0] _e_7977;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n17;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] lr_n17;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[14:0] _e_7979;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n17;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rr_n17;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_8115;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_8117;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_8114;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n17;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_8273;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n18;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n18;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_8275;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n18;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n18;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_8438;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_8440;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_8437;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n18;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_8617;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_8619;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_8616;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n14;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] r_n15;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[41:0] r_n16;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[69:0] r_n17;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[139:0] r_n18;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[279:0] \result ;
    (* src = "src/main.spade:166,26" *)
    logic[14:0] _e_1999;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[279:0] _e_8685;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[139:0] l_n19;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[139:0] r_n19;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[139:0] _e_8716;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[69:0] l_n20;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[69:0] r_n20;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[69:0] _e_8759;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] l_n21;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[41:0] r_n21;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_8814;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n22;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n22;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_8879;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_8878;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_8877;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n1;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_8953;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_8952;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_8951;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n2;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n3;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[41:0] _e_9023;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n23;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] r_n23;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9088;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9087;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9086;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n4;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_9164;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n24;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n24;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9241;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9240;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9239;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n5;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9327;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9326;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9325;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n6;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n7;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[26:0] result_n8;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[44:0] result_n9;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[69:0] _e_9397;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] l_n25;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[41:0] r_n25;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_9452;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n26;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n26;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9517;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9516;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9515;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n10;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9591;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9590;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9589;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n11;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n12;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[41:0] _e_9661;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n27;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] r_n27;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9726;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9725;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9724;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n13;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_9802;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n28;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n28;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9879;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9878;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9877;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n14;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9965;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9964;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9963;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n15;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n16;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[26:0] result_n17;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[44:0] result_n18;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[89:0] result_n19;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[139:0] _e_10029;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[69:0] l_n29;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[69:0] r_n29;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[69:0] _e_10072;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] l_n30;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[41:0] r_n30;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_10127;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n31;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n31;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10192;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10191;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10190;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n20;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10266;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10265;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10264;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n21;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n22;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[41:0] _e_10336;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n32;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] r_n32;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10401;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10400;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10399;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n23;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_10477;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n33;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n33;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10554;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10553;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10552;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n24;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10640;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10639;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10638;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n25;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n26;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[26:0] result_n27;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[44:0] result_n28;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[69:0] _e_10710;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] l_n34;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[41:0] r_n34;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_10765;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n35;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n35;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10830;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10829;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10828;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n29;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10904;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10903;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10902;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n30;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n31;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[41:0] _e_10974;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n36;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] r_n36;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_11039;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_11038;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_11037;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n32;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_11115;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n37;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n37;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_11192;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_11191;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_11190;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n33;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_11278;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_11277;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_11276;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n34;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n35;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[26:0] result_n36;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[44:0] result_n37;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[89:0] result_n38;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[179:0] result_n39;
    (* src = "src/main.spade:161,9" *)
    logic[179:0] _e_1992;
    (* src = "src/main.spade:160,14" *)
    reg[179:0] \buffer ;
    (* src = "src/main.spade:178,39" *)
    logic[8:0] _e_2012;
    (* src = "src/main.spade:180,13" *)
    logic[179:0] _e_2018;
    (* src = "src/main.spade:180,13" *)
    logic[8:0] _e_2017;
    (* src = "src/main.spade:179,9" *)
    logic[8:0] _e_2014;
    (* src = "src/main.spade:178,14" *)
    reg[8:0] \removed ;
    (* src = "<compiler dir>/core/ops.spade:500,9" *)
    logic \valid ;
    localparam[4:0] _e_2033 = 0;
    (* src = "src/main.spade:189,9" *)
    logic[4:0] \safe_index ;
    (* src = "src/main.spade:196,19" *)
    logic[4:0] \address ;
    (* src = "src/main.spade:197,21" *)
    logic[179:0] _e_2040;
    (* src = "src/main.spade:197,21" *)
    logic[8:0] \read_tile ;
    (* src = "src/main.spade:200,46" *)
    logic[8:0] _e_2051;
    (* src = "src/main.spade:200,16" *)
    logic[8:0] _e_2046;
    (* src = "src/main.spade:202,43" *)
    logic[8:0] _e_2058;
    (* src = "src/main.spade:202,16" *)
    logic[8:0] _e_2053;
    localparam[4:0] _e_2065 = 20;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2063;
    (* src = "src/main.spade:199,19" *)
    logic[35:0] _e_2045;
    logic[139:0] result_n40;
    logic[139:0] result_n41;
    logic[69:0] result_n42;
    logic[69:0] result_n43;
    logic[27:0] result_n44;
    logic[41:0] result_n45;
    logic[13:0] result_n46;
    logic[13:0] result_n47;
    logic[13:0] result_n48;
    logic[27:0] result_n49;
    logic[13:0] result_n50;
    logic[13:0] result_n51;
    logic[27:0] result_n52;
    logic[41:0] result_n53;
    logic[13:0] result_n54;
    logic[13:0] result_n55;
    logic[13:0] result_n56;
    logic[27:0] result_n57;
    logic[13:0] result_n58;
    logic[13:0] result_n59;
    logic[69:0] result_n60;
    logic[69:0] result_n61;
    logic[27:0] result_n62;
    logic[41:0] result_n63;
    logic[13:0] result_n64;
    logic[13:0] result_n65;
    logic[13:0] result_n66;
    logic[27:0] result_n67;
    logic[13:0] result_n68;
    logic[13:0] result_n69;
    logic[27:0] result_n70;
    logic[41:0] result_n71;
    logic[13:0] result_n72;
    logic[13:0] result_n73;
    logic[13:0] result_n74;
    logic[27:0] result_n75;
    logic[13:0] result_n76;
    logic[13:0] result_n77;
    assign \clk  = \seq [1];
    assign \nrst  = \seq [0];
    assign \op  = \inputs [15:14];
    assign \wtile  = \inputs [13:5];
    assign \index  = \inputs [4:0];
    assign _e_3195 = {\nrst };
    assign _e_3194 = ~_e_3195;
    assign \rst  = _e_3194;
    assign \do_push  = \op  == _e_1895;
    assign \do_extend  = \op  == _e_1899;
    assign _e_1903 = \len  < _e_1905;
    assign _e_3225 = {\do_extend };
    assign _e_3226 = {_e_1903};
    assign _e_3224 = _e_3225 & _e_3226;
    assign \can_extend  = _e_3224;
    assign _e_3239 = {\do_push };
    assign _e_3240 = {\can_extend };
    assign _e_3238 = _e_3239 | _e_3240;
    assign \write_enable  = _e_3238;
    (* src = "src/main.spade:117,21" *)

    \ring::impl#46::inc  \inc_0 (.self_i(\head ), .output__(\next_head ));
    assign _e_1919 = \write_enable  ? \next_head  : \head ;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \head  <= _e_1917;
        end
        else begin
            \head  <= _e_1919;
        end
    end
    (* src = "src/main.spade:129,13" *)

    \ring::impl#46::inc  \inc_1 (.self_i(\tail ), .output__(_e_1933));
    assign _e_1930 = \do_push  ? _e_1933 : \tail ;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \tail  <= _e_1928;
        end
        else begin
            \tail  <= _e_1930;
        end
    end
    (* src = "<compiler dir>/core/ops.spade:675,9" *)

    \core::ops::impl#95::wrapping_add[2041]  \wrapping_add_0 (.self_i(\len ), .rhs_i(_e_1947), .output__(_e_1945));
    assign _e_1942 = \can_extend  ? _e_1945 : \len ;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \len  <= _e_1940;
        end
        else begin
            \len  <= _e_1942;
        end
    end
    assign _e_1959 = \can_extend  ? _e_1962 : \prev ;
    assign _e_1955 = \do_push  ? _e_1958 : _e_1959;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \prev  <= _e_1953;
        end
        else begin
            \prev  <= _e_1955;
        end
    end
    assign \indices  = {_e_1985, _e_1984, _e_1983, _e_1982, _e_1981, _e_1980, _e_1979, _e_1978, _e_1977, _e_1976, _e_1975, _e_1974, _e_1973, _e_1972, _e_1971, _e_1970, _e_1969, _e_1968, _e_1967, _e_1966};
    (* src = "src/main.spade:160,48" *)

    \std::default::default[2030]  \default_0 (.output__(_e_1990));
    assign _e_1996 = \buffer [179:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2048]  \split_at_0 (.self_i(_e_1996), .output__(_e_3253));
    assign \ll  = _e_3253[179:90];
    assign \lr  = _e_3253[89:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2050]  \split_at_1 (.self_i(\indices ), .output__(_e_3255));
    assign \rl  = _e_3255[99:50];
    assign \rr  = _e_3255[49:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2058]  \split_at_2 (.self_i(\ll ), .output__(_e_3315));
    assign ll_n1 = _e_3315[89:45];
    assign lr_n1 = _e_3315[44:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2060]  \split_at_3 (.self_i(\rl ), .output__(_e_3317));
    assign rl_n1 = _e_3317[49:25];
    assign rr_n1 = _e_3317[24:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2067]  \split_at_4 (.self_i(ll_n1), .output__(_e_3405));
    assign ll_n2 = _e_3405[44:27];
    assign lr_n2 = _e_3405[26:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2068]  \split_at_5 (.self_i(rl_n1), .output__(_e_3407));
    assign rl_n2 = _e_3407[24:15];
    assign rr_n2 = _e_3407[14:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2080]  \split_at_6 (.self_i(ll_n2), .output__(_e_3522));
    assign ll_n3 = _e_3522[17:9];
    assign lr_n3 = _e_3522[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_7 (.self_i(rl_n2), .output__(_e_3524));
    assign rl_n3 = _e_3524[9:5];
    assign rr_n3 = _e_3524[4:0];
    assign _e_3660 = ll_n3;
    assign _e_3662 = rl_n3;
    assign _e_3659 = {_e_3660, _e_3662};
    assign \l  = {_e_3659};
    assign _e_3812 = lr_n3;
    assign _e_3814 = rr_n3;
    assign _e_3811 = {_e_3812, _e_3814};
    assign \r  = {_e_3811};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2083]  \concat_0 (.self_i(\l ), .other_i(\r ), .output__(l_n1));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2085]  \split_at_8 (.self_i(lr_n2), .output__(_e_3952));
    assign ll_n4 = _e_3952[26:18];
    assign lr_n4 = _e_3952[17:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2086]  \split_at_9 (.self_i(rr_n2), .output__(_e_3954));
    assign rl_n4 = _e_3954[14:10];
    assign rr_n4 = _e_3954[9:0];
    assign _e_4090 = ll_n4;
    assign _e_4092 = rl_n4;
    assign _e_4089 = {_e_4090, _e_4092};
    assign l_n2 = {_e_4089};
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2080]  \split_at_10 (.self_i(lr_n4), .output__(_e_4248));
    assign ll_n5 = _e_4248[17:9];
    assign lr_n5 = _e_4248[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_11 (.self_i(rr_n4), .output__(_e_4250));
    assign rl_n5 = _e_4250[9:5];
    assign rr_n5 = _e_4250[4:0];
    assign _e_4413 = ll_n5;
    assign _e_4415 = rl_n5;
    assign _e_4412 = {_e_4413, _e_4415};
    assign l_n3 = {_e_4412};
    assign _e_4592 = lr_n5;
    assign _e_4594 = rr_n5;
    assign _e_4591 = {_e_4592, _e_4594};
    assign r_n1 = {_e_4591};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2083]  \concat_1 (.self_i(l_n3), .other_i(r_n1), .output__(r_n2));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2087]  \concat_2 (.self_i(l_n2), .other_i(r_n2), .output__(r_n3));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2071]  \concat_3 (.self_i(l_n1), .other_i(r_n3), .output__(l_n4));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2067]  \split_at_12 (.self_i(lr_n1), .output__(_e_4723));
    assign ll_n6 = _e_4723[44:27];
    assign lr_n6 = _e_4723[26:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2068]  \split_at_13 (.self_i(rr_n1), .output__(_e_4725));
    assign rl_n6 = _e_4725[24:15];
    assign rr_n6 = _e_4725[14:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2080]  \split_at_14 (.self_i(ll_n6), .output__(_e_4840));
    assign ll_n7 = _e_4840[17:9];
    assign lr_n7 = _e_4840[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_15 (.self_i(rl_n6), .output__(_e_4842));
    assign rl_n7 = _e_4842[9:5];
    assign rr_n7 = _e_4842[4:0];
    assign _e_4978 = ll_n7;
    assign _e_4980 = rl_n7;
    assign _e_4977 = {_e_4978, _e_4980};
    assign l_n5 = {_e_4977};
    assign _e_5130 = lr_n7;
    assign _e_5132 = rr_n7;
    assign _e_5129 = {_e_5130, _e_5132};
    assign r_n4 = {_e_5129};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2083]  \concat_4 (.self_i(l_n5), .other_i(r_n4), .output__(l_n6));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2085]  \split_at_16 (.self_i(lr_n6), .output__(_e_5270));
    assign ll_n8 = _e_5270[26:18];
    assign lr_n8 = _e_5270[17:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2086]  \split_at_17 (.self_i(rr_n6), .output__(_e_5272));
    assign rl_n8 = _e_5272[14:10];
    assign rr_n8 = _e_5272[9:0];
    assign _e_5408 = ll_n8;
    assign _e_5410 = rl_n8;
    assign _e_5407 = {_e_5408, _e_5410};
    assign l_n7 = {_e_5407};
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2080]  \split_at_18 (.self_i(lr_n8), .output__(_e_5566));
    assign ll_n9 = _e_5566[17:9];
    assign lr_n9 = _e_5566[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_19 (.self_i(rr_n8), .output__(_e_5568));
    assign rl_n9 = _e_5568[9:5];
    assign rr_n9 = _e_5568[4:0];
    assign _e_5731 = ll_n9;
    assign _e_5733 = rl_n9;
    assign _e_5730 = {_e_5731, _e_5733};
    assign l_n8 = {_e_5730};
    assign _e_5910 = lr_n9;
    assign _e_5912 = rr_n9;
    assign _e_5909 = {_e_5910, _e_5912};
    assign r_n5 = {_e_5909};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2083]  \concat_5 (.self_i(l_n8), .other_i(r_n5), .output__(r_n6));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2087]  \concat_6 (.self_i(l_n7), .other_i(r_n6), .output__(r_n7));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2071]  \concat_7 (.self_i(l_n6), .other_i(r_n7), .output__(r_n8));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2063]  \concat_8 (.self_i(l_n4), .other_i(r_n8), .output__(l_n9));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2058]  \split_at_20 (.self_i(\lr ), .output__(_e_6022));
    assign ll_n10 = _e_6022[89:45];
    assign lr_n10 = _e_6022[44:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2060]  \split_at_21 (.self_i(\rr ), .output__(_e_6024));
    assign rl_n10 = _e_6024[49:25];
    assign rr_n10 = _e_6024[24:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2067]  \split_at_22 (.self_i(ll_n10), .output__(_e_6112));
    assign ll_n11 = _e_6112[44:27];
    assign lr_n11 = _e_6112[26:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2068]  \split_at_23 (.self_i(rl_n10), .output__(_e_6114));
    assign rl_n11 = _e_6114[24:15];
    assign rr_n11 = _e_6114[14:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2080]  \split_at_24 (.self_i(ll_n11), .output__(_e_6229));
    assign ll_n12 = _e_6229[17:9];
    assign lr_n12 = _e_6229[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_25 (.self_i(rl_n11), .output__(_e_6231));
    assign rl_n12 = _e_6231[9:5];
    assign rr_n12 = _e_6231[4:0];
    assign _e_6367 = ll_n12;
    assign _e_6369 = rl_n12;
    assign _e_6366 = {_e_6367, _e_6369};
    assign l_n10 = {_e_6366};
    assign _e_6519 = lr_n12;
    assign _e_6521 = rr_n12;
    assign _e_6518 = {_e_6519, _e_6521};
    assign r_n9 = {_e_6518};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2083]  \concat_9 (.self_i(l_n10), .other_i(r_n9), .output__(l_n11));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2085]  \split_at_26 (.self_i(lr_n11), .output__(_e_6659));
    assign ll_n13 = _e_6659[26:18];
    assign lr_n13 = _e_6659[17:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2086]  \split_at_27 (.self_i(rr_n11), .output__(_e_6661));
    assign rl_n13 = _e_6661[14:10];
    assign rr_n13 = _e_6661[9:0];
    assign _e_6797 = ll_n13;
    assign _e_6799 = rl_n13;
    assign _e_6796 = {_e_6797, _e_6799};
    assign l_n12 = {_e_6796};
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2080]  \split_at_28 (.self_i(lr_n13), .output__(_e_6955));
    assign ll_n14 = _e_6955[17:9];
    assign lr_n14 = _e_6955[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_29 (.self_i(rr_n13), .output__(_e_6957));
    assign rl_n14 = _e_6957[9:5];
    assign rr_n14 = _e_6957[4:0];
    assign _e_7120 = ll_n14;
    assign _e_7122 = rl_n14;
    assign _e_7119 = {_e_7120, _e_7122};
    assign l_n13 = {_e_7119};
    assign _e_7299 = lr_n14;
    assign _e_7301 = rr_n14;
    assign _e_7298 = {_e_7299, _e_7301};
    assign r_n10 = {_e_7298};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2083]  \concat_10 (.self_i(l_n13), .other_i(r_n10), .output__(r_n11));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2087]  \concat_11 (.self_i(l_n12), .other_i(r_n11), .output__(r_n12));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2071]  \concat_12 (.self_i(l_n11), .other_i(r_n12), .output__(l_n14));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2067]  \split_at_30 (.self_i(lr_n10), .output__(_e_7430));
    assign ll_n15 = _e_7430[44:27];
    assign lr_n15 = _e_7430[26:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2068]  \split_at_31 (.self_i(rr_n10), .output__(_e_7432));
    assign rl_n15 = _e_7432[24:15];
    assign rr_n15 = _e_7432[14:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2080]  \split_at_32 (.self_i(ll_n15), .output__(_e_7547));
    assign ll_n16 = _e_7547[17:9];
    assign lr_n16 = _e_7547[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_33 (.self_i(rl_n15), .output__(_e_7549));
    assign rl_n16 = _e_7549[9:5];
    assign rr_n16 = _e_7549[4:0];
    assign _e_7685 = ll_n16;
    assign _e_7687 = rl_n16;
    assign _e_7684 = {_e_7685, _e_7687};
    assign l_n15 = {_e_7684};
    assign _e_7837 = lr_n16;
    assign _e_7839 = rr_n16;
    assign _e_7836 = {_e_7837, _e_7839};
    assign r_n13 = {_e_7836};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2083]  \concat_13 (.self_i(l_n15), .other_i(r_n13), .output__(l_n16));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2085]  \split_at_34 (.self_i(lr_n15), .output__(_e_7977));
    assign ll_n17 = _e_7977[26:18];
    assign lr_n17 = _e_7977[17:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2086]  \split_at_35 (.self_i(rr_n15), .output__(_e_7979));
    assign rl_n17 = _e_7979[14:10];
    assign rr_n17 = _e_7979[9:0];
    assign _e_8115 = ll_n17;
    assign _e_8117 = rl_n17;
    assign _e_8114 = {_e_8115, _e_8117};
    assign l_n17 = {_e_8114};
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2080]  \split_at_36 (.self_i(lr_n17), .output__(_e_8273));
    assign ll_n18 = _e_8273[17:9];
    assign lr_n18 = _e_8273[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_37 (.self_i(rr_n17), .output__(_e_8275));
    assign rl_n18 = _e_8275[9:5];
    assign rr_n18 = _e_8275[4:0];
    assign _e_8438 = ll_n18;
    assign _e_8440 = rl_n18;
    assign _e_8437 = {_e_8438, _e_8440};
    assign l_n18 = {_e_8437};
    assign _e_8617 = lr_n18;
    assign _e_8619 = rr_n18;
    assign _e_8616 = {_e_8617, _e_8619};
    assign r_n14 = {_e_8616};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2083]  \concat_14 (.self_i(l_n18), .other_i(r_n14), .output__(r_n15));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2087]  \concat_15 (.self_i(l_n17), .other_i(r_n15), .output__(r_n16));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2071]  \concat_16 (.self_i(l_n16), .other_i(r_n16), .output__(r_n17));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2063]  \concat_17 (.self_i(l_n14), .other_i(r_n17), .output__(r_n18));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2053]  \concat_18 (.self_i(l_n9), .other_i(r_n18), .output__(\result ));
    assign _e_1999 = {\next_head , \wtile , \write_enable };
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2047]  \split_at_38 (.self_i(\result ), .output__(_e_8685));
    assign l_n19 = _e_8685[279:140];
    assign r_n19 = _e_8685[139:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2057]  \split_at_39 (.self_i(l_n19), .output__(_e_8716));
    assign l_n20 = _e_8716[139:70];
    assign r_n20 = _e_8716[69:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2074]  \split_at_40 (.self_i(l_n20), .output__(_e_8759));
    assign l_n21 = _e_8759[69:42];
    assign r_n21 = _e_8759[41:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2094]  \split_at_41 (.self_i(l_n21), .output__(_e_8814));
    assign l_n22 = _e_8814[27:14];
    assign r_n22 = _e_8814[13:0];
    assign _e_8879 = l_n22;
    assign _e_8878 = {_e_8879};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_0 (.self_i(_e_1999), .args_i(_e_8878), .output__(_e_8877));
    assign result_n1 = {_e_8877};
    assign _e_8953 = r_n22;
    assign _e_8952 = {_e_8953};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_1 (.self_i(_e_1999), .args_i(_e_8952), .output__(_e_8951));
    assign result_n2 = {_e_8951};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2095]  \concat_19 (.self_i(result_n1), .other_i(result_n2), .output__(result_n3));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2090]  \split_at_42 (.self_i(r_n21), .output__(_e_9023));
    assign l_n23 = _e_9023[41:28];
    assign r_n23 = _e_9023[27:0];
    assign _e_9088 = l_n23;
    assign _e_9087 = {_e_9088};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_2 (.self_i(_e_1999), .args_i(_e_9087), .output__(_e_9086));
    assign result_n4 = {_e_9086};
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2094]  \split_at_43 (.self_i(r_n23), .output__(_e_9164));
    assign l_n24 = _e_9164[27:14];
    assign r_n24 = _e_9164[13:0];
    assign _e_9241 = l_n24;
    assign _e_9240 = {_e_9241};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_3 (.self_i(_e_1999), .args_i(_e_9240), .output__(_e_9239));
    assign result_n5 = {_e_9239};
    assign _e_9327 = r_n24;
    assign _e_9326 = {_e_9327};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_4 (.self_i(_e_1999), .args_i(_e_9326), .output__(_e_9325));
    assign result_n6 = {_e_9325};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2095]  \concat_20 (.self_i(result_n5), .other_i(result_n6), .output__(result_n7));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2093]  \concat_21 (.self_i(result_n4), .other_i(result_n7), .output__(result_n8));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2078]  \concat_22 (.self_i(result_n3), .other_i(result_n8), .output__(result_n9));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2074]  \split_at_44 (.self_i(r_n20), .output__(_e_9397));
    assign l_n25 = _e_9397[69:42];
    assign r_n25 = _e_9397[41:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2094]  \split_at_45 (.self_i(l_n25), .output__(_e_9452));
    assign l_n26 = _e_9452[27:14];
    assign r_n26 = _e_9452[13:0];
    assign _e_9517 = l_n26;
    assign _e_9516 = {_e_9517};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_5 (.self_i(_e_1999), .args_i(_e_9516), .output__(_e_9515));
    assign result_n10 = {_e_9515};
    assign _e_9591 = r_n26;
    assign _e_9590 = {_e_9591};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_6 (.self_i(_e_1999), .args_i(_e_9590), .output__(_e_9589));
    assign result_n11 = {_e_9589};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2095]  \concat_23 (.self_i(result_n10), .other_i(result_n11), .output__(result_n12));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2090]  \split_at_46 (.self_i(r_n25), .output__(_e_9661));
    assign l_n27 = _e_9661[41:28];
    assign r_n27 = _e_9661[27:0];
    assign _e_9726 = l_n27;
    assign _e_9725 = {_e_9726};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_7 (.self_i(_e_1999), .args_i(_e_9725), .output__(_e_9724));
    assign result_n13 = {_e_9724};
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2094]  \split_at_47 (.self_i(r_n27), .output__(_e_9802));
    assign l_n28 = _e_9802[27:14];
    assign r_n28 = _e_9802[13:0];
    assign _e_9879 = l_n28;
    assign _e_9878 = {_e_9879};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_8 (.self_i(_e_1999), .args_i(_e_9878), .output__(_e_9877));
    assign result_n14 = {_e_9877};
    assign _e_9965 = r_n28;
    assign _e_9964 = {_e_9965};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_9 (.self_i(_e_1999), .args_i(_e_9964), .output__(_e_9963));
    assign result_n15 = {_e_9963};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2095]  \concat_24 (.self_i(result_n14), .other_i(result_n15), .output__(result_n16));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2093]  \concat_25 (.self_i(result_n13), .other_i(result_n16), .output__(result_n17));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2078]  \concat_26 (.self_i(result_n12), .other_i(result_n17), .output__(result_n18));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2062]  \concat_27 (.self_i(result_n9), .other_i(result_n18), .output__(result_n19));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2057]  \split_at_48 (.self_i(r_n19), .output__(_e_10029));
    assign l_n29 = _e_10029[139:70];
    assign r_n29 = _e_10029[69:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2074]  \split_at_49 (.self_i(l_n29), .output__(_e_10072));
    assign l_n30 = _e_10072[69:42];
    assign r_n30 = _e_10072[41:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2094]  \split_at_50 (.self_i(l_n30), .output__(_e_10127));
    assign l_n31 = _e_10127[27:14];
    assign r_n31 = _e_10127[13:0];
    assign _e_10192 = l_n31;
    assign _e_10191 = {_e_10192};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_10 (.self_i(_e_1999), .args_i(_e_10191), .output__(_e_10190));
    assign result_n20 = {_e_10190};
    assign _e_10266 = r_n31;
    assign _e_10265 = {_e_10266};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_11 (.self_i(_e_1999), .args_i(_e_10265), .output__(_e_10264));
    assign result_n21 = {_e_10264};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2095]  \concat_28 (.self_i(result_n20), .other_i(result_n21), .output__(result_n22));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2090]  \split_at_51 (.self_i(r_n30), .output__(_e_10336));
    assign l_n32 = _e_10336[41:28];
    assign r_n32 = _e_10336[27:0];
    assign _e_10401 = l_n32;
    assign _e_10400 = {_e_10401};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_12 (.self_i(_e_1999), .args_i(_e_10400), .output__(_e_10399));
    assign result_n23 = {_e_10399};
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2094]  \split_at_52 (.self_i(r_n32), .output__(_e_10477));
    assign l_n33 = _e_10477[27:14];
    assign r_n33 = _e_10477[13:0];
    assign _e_10554 = l_n33;
    assign _e_10553 = {_e_10554};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_13 (.self_i(_e_1999), .args_i(_e_10553), .output__(_e_10552));
    assign result_n24 = {_e_10552};
    assign _e_10640 = r_n33;
    assign _e_10639 = {_e_10640};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_14 (.self_i(_e_1999), .args_i(_e_10639), .output__(_e_10638));
    assign result_n25 = {_e_10638};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2095]  \concat_29 (.self_i(result_n24), .other_i(result_n25), .output__(result_n26));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2093]  \concat_30 (.self_i(result_n23), .other_i(result_n26), .output__(result_n27));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2078]  \concat_31 (.self_i(result_n22), .other_i(result_n27), .output__(result_n28));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2074]  \split_at_53 (.self_i(r_n29), .output__(_e_10710));
    assign l_n34 = _e_10710[69:42];
    assign r_n34 = _e_10710[41:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2094]  \split_at_54 (.self_i(l_n34), .output__(_e_10765));
    assign l_n35 = _e_10765[27:14];
    assign r_n35 = _e_10765[13:0];
    assign _e_10830 = l_n35;
    assign _e_10829 = {_e_10830};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_15 (.self_i(_e_1999), .args_i(_e_10829), .output__(_e_10828));
    assign result_n29 = {_e_10828};
    assign _e_10904 = r_n35;
    assign _e_10903 = {_e_10904};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_16 (.self_i(_e_1999), .args_i(_e_10903), .output__(_e_10902));
    assign result_n30 = {_e_10902};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2095]  \concat_32 (.self_i(result_n29), .other_i(result_n30), .output__(result_n31));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2090]  \split_at_55 (.self_i(r_n34), .output__(_e_10974));
    assign l_n36 = _e_10974[41:28];
    assign r_n36 = _e_10974[27:0];
    assign _e_11039 = l_n36;
    assign _e_11038 = {_e_11039};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_17 (.self_i(_e_1999), .args_i(_e_11038), .output__(_e_11037));
    assign result_n32 = {_e_11037};
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2094]  \split_at_56 (.self_i(r_n36), .output__(_e_11115));
    assign l_n37 = _e_11115[27:14];
    assign r_n37 = _e_11115[13:0];
    assign _e_11192 = l_n37;
    assign _e_11191 = {_e_11192};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_18 (.self_i(_e_1999), .args_i(_e_11191), .output__(_e_11190));
    assign result_n33 = {_e_11190};
    assign _e_11278 = r_n37;
    assign _e_11277 = {_e_11278};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2097]  \call_19 (.self_i(_e_1999), .args_i(_e_11277), .output__(_e_11276));
    assign result_n34 = {_e_11276};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2095]  \concat_33 (.self_i(result_n33), .other_i(result_n34), .output__(result_n35));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2093]  \concat_34 (.self_i(result_n32), .other_i(result_n35), .output__(result_n36));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2078]  \concat_35 (.self_i(result_n31), .other_i(result_n36), .output__(result_n37));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2062]  \concat_36 (.self_i(result_n28), .other_i(result_n37), .output__(result_n38));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2051]  \concat_37 (.self_i(result_n19), .other_i(result_n38), .output__(result_n39));
    assign _e_1992 = {result_n39};
    always @(posedge \clk ) begin
        if (\rst ) begin
            \buffer  <= _e_1990;
        end
        else begin
            \buffer  <= _e_1992;
        end
    end
    (* src = "src/main.spade:178,39" *)

    \std::default::default[2035]  \default_1 (.output__(_e_2012));
    assign _e_2018 = \buffer [179:0];
    assign _e_2017 = _e_2018[\tail  * 9+:9];
    assign _e_2014 = \do_push  ? _e_2017 : \removed ;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \removed  <= _e_2012;
        end
        else begin
            \removed  <= _e_2014;
        end
    end
    assign \valid  = \index  < \len ;
    assign \safe_index  = \valid  ? \index  : _e_2033;
    (* src = "src/main.spade:196,19" *)

    \ring::impl#46::sub  \sub_0 (.self_i(\head ), .other_i(\safe_index ), .output__(\address ));
    assign _e_2040 = \buffer [179:0];
    assign \read_tile  = _e_2040[\address  * 9+:9];
    (* src = "src/main.spade:200,46" *)

    \std::default::default[2035]  \default_2 (.output__(_e_2051));
    assign _e_2046 = \valid  ? \read_tile  : _e_2051;
    (* src = "src/main.spade:202,43" *)

    \std::default::default[2035]  \default_3 (.output__(_e_2058));
    assign _e_2053 = \prev  ? \removed  : _e_2058;
    assign _e_2063 = \len  == _e_2065;
    assign _e_2045 = {_e_2046, \valid , _e_2053, \prev , \head , \tail , \len , _e_2063};
    assign \outputs_mut  = _e_2045;


    assign result_n40 = l_n9;
    assign result_n41 = r_n18;
    assign result_n42 = l_n4;
    assign result_n43 = r_n8;
    assign result_n44 = l_n1;
    assign result_n45 = r_n3;
    assign result_n46 = \l ;
    assign result_n47 = \r ;
    assign result_n48 = l_n2;
    assign result_n49 = r_n2;
    assign result_n50 = l_n3;
    assign result_n51 = r_n1;
    assign result_n52 = l_n6;
    assign result_n53 = r_n7;
    assign result_n54 = l_n5;
    assign result_n55 = r_n4;
    assign result_n56 = l_n7;
    assign result_n57 = r_n6;
    assign result_n58 = l_n8;
    assign result_n59 = r_n5;
    assign result_n60 = l_n14;
    assign result_n61 = r_n17;
    assign result_n62 = l_n11;
    assign result_n63 = r_n12;
    assign result_n64 = l_n10;
    assign result_n65 = r_n9;
    assign result_n66 = l_n12;
    assign result_n67 = r_n11;
    assign result_n68 = l_n13;
    assign result_n69 = r_n10;
    assign result_n70 = l_n16;
    assign result_n71 = r_n16;
    assign result_n72 = l_n15;
    assign result_n73 = r_n13;
    assign result_n74 = l_n17;
    assign result_n75 = r_n15;
    assign result_n76 = l_n18;
    assign result_n77 = r_n14;
endmodule


module \std::array::impl#0::concat[2095]  (
        input[8:0] self_i,
        input[8:0] other_i,
        output[17:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2095] )
    logic[8:0] \self ;
    assign \self  = self_i;
    logic[8:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[17:0] _e_107;
    logic[17:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2083]  (
        input[13:0] self_i,
        input[13:0] other_i,
        output[27:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2083] )
    logic[13:0] \self ;
    assign \self  = self_i;
    logic[13:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[27:0] _e_107;
    logic[27:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2093]  (
        input[8:0] self_i,
        input[17:0] other_i,
        output[26:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2093] )
    logic[8:0] \self ;
    assign \self  = self_i;
    logic[17:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[26:0] _e_107;
    logic[26:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2087]  (
        input[13:0] self_i,
        input[27:0] other_i,
        output[41:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2087] )
    logic[13:0] \self ;
    assign \self  = self_i;
    logic[27:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[41:0] _e_107;
    logic[41:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2078]  (
        input[17:0] self_i,
        input[26:0] other_i,
        output[44:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2078] )
    logic[17:0] \self ;
    assign \self  = self_i;
    logic[26:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[44:0] _e_107;
    logic[44:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2071]  (
        input[27:0] self_i,
        input[41:0] other_i,
        output[69:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2071] )
    logic[27:0] \self ;
    assign \self  = self_i;
    logic[41:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[69:0] _e_107;
    logic[69:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2062]  (
        input[44:0] self_i,
        input[44:0] other_i,
        output[89:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2062] )
    logic[44:0] \self ;
    assign \self  = self_i;
    logic[44:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[89:0] _e_107;
    logic[89:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2063]  (
        input[69:0] self_i,
        input[69:0] other_i,
        output[139:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2063] )
    logic[69:0] \self ;
    assign \self  = self_i;
    logic[69:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[139:0] _e_107;
    logic[139:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2051]  (
        input[89:0] self_i,
        input[89:0] other_i,
        output[179:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2051] )
    logic[89:0] \self ;
    assign \self  = self_i;
    logic[89:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[179:0] _e_107;
    logic[179:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2053]  (
        input[139:0] self_i,
        input[139:0] other_i,
        output[279:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2053] )
    logic[139:0] \self ;
    assign \self  = self_i;
    logic[139:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[279:0] _e_107;
    logic[279:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::concat[2037]  (
        input[26:0] self_i,
        input[152:0] other_i,
        output[179:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2037] )
    logic[26:0] \self ;
    assign \self  = self_i;
    logic[152:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/stdlib/array.spade:154,39" *)
    logic[179:0] _e_107;
    logic[179:0] _e_106;
    assign _e_107 = {\other , \self };
    assign _e_106 = _e_107;
    assign output__ = _e_106;
endmodule


module \std::array::impl#0::split_at[2080]  (
        input[17:0] self_i,
        output[17:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2080] )
    logic[17:0] \self ;
    assign \self  = self_i;
    logic[17:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[8:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[8:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[17:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[17:9];
    assign \l  = _e_265[8:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2085]  (
        input[26:0] self_i,
        output[26:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2085] )
    logic[26:0] \self ;
    assign \self  = self_i;
    logic[26:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[17:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[8:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[26:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[26:9];
    assign \l  = _e_265[8:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2081]  (
        input[9:0] self_i,
        output[9:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2081] )
    logic[9:0] \self ;
    assign \self  = self_i;
    logic[9:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[4:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[4:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[9:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[9:5];
    assign \l  = _e_265[4:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2086]  (
        input[14:0] self_i,
        output[14:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2086] )
    logic[14:0] \self ;
    assign \self  = self_i;
    logic[14:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[9:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[4:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[14:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[14:5];
    assign \l  = _e_265[4:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2094]  (
        input[27:0] self_i,
        output[27:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2094] )
    logic[27:0] \self ;
    assign \self  = self_i;
    logic[27:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[13:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[13:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[27:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[27:14];
    assign \l  = _e_265[13:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2090]  (
        input[41:0] self_i,
        output[41:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2090] )
    logic[41:0] \self ;
    assign \self  = self_i;
    logic[41:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[27:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[13:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[41:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[41:14];
    assign \l  = _e_265[13:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2067]  (
        input[44:0] self_i,
        output[44:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2067] )
    logic[44:0] \self ;
    assign \self  = self_i;
    logic[44:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[26:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[17:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[44:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[44:18];
    assign \l  = _e_265[17:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2068]  (
        input[24:0] self_i,
        output[24:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2068] )
    logic[24:0] \self ;
    assign \self  = self_i;
    logic[24:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[14:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[9:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[24:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[24:10];
    assign \l  = _e_265[9:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2074]  (
        input[69:0] self_i,
        output[69:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2074] )
    logic[69:0] \self ;
    assign \self  = self_i;
    logic[69:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[41:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[27:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[69:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[69:28];
    assign \l  = _e_265[27:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2058]  (
        input[89:0] self_i,
        output[89:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2058] )
    logic[89:0] \self ;
    assign \self  = self_i;
    logic[89:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[44:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[44:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[89:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[89:45];
    assign \l  = _e_265[44:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2060]  (
        input[49:0] self_i,
        output[49:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2060] )
    logic[49:0] \self ;
    assign \self  = self_i;
    logic[49:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[24:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[24:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[49:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[49:25];
    assign \l  = _e_265[24:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2057]  (
        input[139:0] self_i,
        output[139:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2057] )
    logic[139:0] \self ;
    assign \self  = self_i;
    logic[139:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[69:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[69:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[139:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[139:70];
    assign \l  = _e_265[69:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2048]  (
        input[179:0] self_i,
        output[179:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2048] )
    logic[179:0] \self ;
    assign \self  = self_i;
    logic[179:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[89:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[89:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[179:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[179:90];
    assign \l  = _e_265[89:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2050]  (
        input[99:0] self_i,
        output[99:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2050] )
    logic[99:0] \self ;
    assign \self  = self_i;
    logic[99:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[49:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[49:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[99:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[99:50];
    assign \l  = _e_265[49:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::array::impl#0::split_at[2047]  (
        input[279:0] self_i,
        output[279:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2047] )
    logic[279:0] \self ;
    assign \self  = self_i;
    logic[279:0] _e_265;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[139:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:329,13" *)
    logic[139:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:330,9" *)
    logic[279:0] _e_270;
    assign _e_265 = \self ;
    assign \r  = _e_265[279:140];
    assign \l  = _e_265[139:0];
    assign _e_270 = {\l , \r };
    assign output__ = _e_270;
endmodule


module \std::conv::impl#11::as_clock  (
        input self_i,
        output output__
    );
    `COCOTB_CODE( std::conv::impl#11::as_clock )
    logic \self ;
    assign \self  = self_i;
    logic _e_830;
    assign _e_830 = \self ;
    assign output__ = _e_830;
endmodule


module \std::conv::impl#11::as_uint  (
        input self_i,
        output output__
    );
    `COCOTB_CODE( std::conv::impl#11::as_uint )
    logic \self ;
    assign \self  = self_i;
    logic _e_834;
    assign _e_834 = \self ;
    assign output__ = _e_834;
endmodule


module \std::conv::impl#12::as_bool  (
        input self_i,
        output output__
    );
    `COCOTB_CODE( std::conv::impl#12::as_bool )
    logic \self ;
    assign \self  = self_i;
    logic _e_845;
    assign _e_845 = \self ;
    assign output__ = _e_845;
endmodule


module \std::conv::impl#13::as_bool  (
        input self_i,
        output output__
    );
    `COCOTB_CODE( std::conv::impl#13::as_bool )
    logic \self ;
    assign \self  = self_i;
    logic _e_853;
    assign _e_853 = \self ;
    assign output__ = _e_853;
endmodule


module \std::default::impl#18::default  (
        output output__
    );
    `COCOTB_CODE( std::default::impl#18::default )
    localparam[0:0] _e_929 = 0;
    assign output__ = _e_929;
endmodule


module \std::default::impl#19::default  (

    );
    `COCOTB_CODE( std::default::impl#19::default )

endmodule


module \ring::impl#46::inc  (
        input[4:0] self_i,
        output[4:0] output__
    );
    `COCOTB_CODE( ring::impl#46::inc )
    logic[4:0] \self ;
    assign \self  = self_i;
    localparam[4:0] _e_1823 = 19;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_1821;
    localparam[4:0] _e_1825 = 0;
    localparam[4:0] _e_1829 = 1;
    (* src = "<compiler dir>/core/ops.spade:675,9" *)
    logic[4:0] _e_1827;
    (* src = "src/main.spade:5,9" *)
    logic[4:0] _e_1820;
    assign _e_1821 = \self  == _e_1823;
    (* src = "<compiler dir>/core/ops.spade:675,9" *)

    \core::ops::impl#95::wrapping_add[2041]  \wrapping_add_0 (.self_i(\self ), .rhs_i(_e_1829), .output__(_e_1827));
    assign _e_1820 = _e_1821 ? _e_1825 : _e_1827;
    assign output__ = _e_1820;
endmodule


module \ring::impl#46::sub  (
        input[4:0] self_i,
        input[4:0] other_i,
        output[4:0] output__
    );
    `COCOTB_CODE( ring::impl#46::sub )
    logic[4:0] \self ;
    assign \self  = self_i;
    logic[4:0] \other ;
    assign \other  = other_i;
    (* src = "<compiler dir>/core/ops.spade:515,9" *)
    logic _e_1832;
    (* src = "<compiler dir>/core/ops.spade:680,9" *)
    logic[4:0] _e_1836;
    localparam[4:0] _e_1843 = 20;
    (* src = "<compiler dir>/core/ops.spade:675,9" *)
    logic[4:0] _e_1841;
    (* src = "<compiler dir>/core/ops.spade:680,9" *)
    logic[4:0] _e_1840;
    (* src = "src/main.spade:18,9" *)
    logic[4:0] _e_1831;
    assign _e_1832 = \self  >= \other ;
    (* src = "<compiler dir>/core/ops.spade:680,9" *)

    \core::ops::impl#97::wrapping_sub[2043]  \wrapping_sub_0 (.self_i(\self ), .rhs_i(\other ), .output__(_e_1836));
    (* src = "<compiler dir>/core/ops.spade:675,9" *)

    \core::ops::impl#95::wrapping_add[2041]  \wrapping_add_0 (.self_i(\self ), .rhs_i(_e_1843), .output__(_e_1841));
    (* src = "<compiler dir>/core/ops.spade:680,9" *)

    \core::ops::impl#97::wrapping_sub[2043]  \wrapping_sub_1 (.self_i(_e_1841), .rhs_i(\other ), .output__(_e_1840));
    assign _e_1831 = _e_1832 ? _e_1836 : _e_1840;
    assign output__ = _e_1831;
endmodule


module \ring::impl#47::default  (
        output[8:0] output__
    );
    `COCOTB_CODE( ring::impl#47::default )
    localparam[4:0] _e_1847 = 0;
    localparam[3:0] _e_1848 = 0;
    (* src = "src/main.spade:37,9" *)
    logic[8:0] _e_1846;
    assign _e_1846 = {_e_1847, _e_1848};
    assign output__ = _e_1846;
endmodule


module \ring::impl#48::default  (
        output[179:0] output__
    );
    `COCOTB_CODE( ring::impl#48::default )
    localparam[4:0] _e_1854 = 10;
    localparam[3:0] _e_1855 = 4;
    (* src = "src/main.spade:51,17" *)
    logic[8:0] _e_1853;
    localparam[4:0] _e_1857 = 9;
    localparam[3:0] _e_1858 = 4;
    (* src = "src/main.spade:52,17" *)
    logic[8:0] _e_1856;
    localparam[4:0] _e_1860 = 8;
    localparam[3:0] _e_1861 = 4;
    (* src = "src/main.spade:53,17" *)
    logic[8:0] _e_1859;
    (* src = "src/main.spade:50,20" *)
    logic[26:0] _e_1852;
    (* src = "src/main.spade:54,23" *)
    logic[8:0] _e_1863;
    (* src = "src/main.spade:54,22" *)
    logic[152:0] _e_1862;
    (* src = "src/main.spade:50,20" *)
    logic[179:0] _e_1851;
    (* src = "src/main.spade:49,9" *)
    logic[179:0] _e_1850;
    assign _e_1853 = {_e_1854, _e_1855};
    assign _e_1856 = {_e_1857, _e_1858};
    assign _e_1859 = {_e_1860, _e_1861};
    assign _e_1852 = {_e_1859, _e_1856, _e_1853};
    (* src = "src/main.spade:54,23" *)

    \std::default::default[2035]  \default_0 (.output__(_e_1863));
    assign _e_1862 = {_e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863};
    (* src = "src/main.spade:50,20" *)

    \std::array::impl#0::concat[2037]  \concat_0 (.self_i(_e_1852), .other_i(_e_1862), .output__(_e_1851));
    assign _e_1850 = {_e_1851};
    assign output__ = _e_1850;
endmodule


module \ring::impl#49::call[2097]  (
        input[14:0] self_i,
        input[13:0] args_i,
        output[8:0] output__
    );
    `COCOTB_CODE( ring::impl#49::call[2097] )
    logic[14:0] \self ;
    assign \self  = self_i;
    logic[13:0] \args ;
    assign \args  = args_i;
    (* src = "<str>:1,1" *)
    logic[13:0] \entry ;
    (* src = "src/main.spade:117,9" *)
    logic[4:0] \next_head ;
    (* src = "src/main.spade:104,21" *)
    logic[8:0] \wtile ;
    (* src = "src/main.spade:114,9" *)
    logic \write_enable ;
    (* src = "src/main.spade:167,25" *)
    logic[8:0] _e_2001;
    assign \entry  = \args [13:0];
    assign \next_head  = \self [14:10];
    assign \wtile  = \self [9:1];
    assign \write_enable  = \self [0];
    (* src = "src/main.spade:167,25" *)

    \ring::update_slot  \update_slot_0 (.entry_i(\entry ), .address_i(\next_head ), .value_i(\wtile ), .enable_i(\write_enable ), .output__(_e_2001));
    assign output__ = _e_2001;
endmodule


module \core::ops::impl#95::wrapping_add[2041]  (
        input[4:0] self_i,
        input[4:0] rhs_i,
        output[4:0] output__
    );
    `COCOTB_CODE( core::ops::impl#95::wrapping_add[2041] )
    logic[4:0] \self ;
    assign \self  = self_i;
    logic[4:0] \rhs ;
    assign \rhs  = rhs_i;
    (* src = "<compiler dir>/core/ops.spade:212,62" *)
    logic[5:0] _e_2421;
    logic[5:0] \bits ;
    (* src = "<compiler dir>/core/ops.spade:213,34" *)
    logic[4:0] _e_2426;
    logic[4:0] _e_2425;
    assign _e_2421 = \self  + \rhs ;
    assign \bits  = _e_2421;
    assign _e_2426 = \bits [4-:5];
    assign _e_2425 = _e_2426;
    assign output__ = _e_2425;
endmodule


module \core::ops::impl#97::wrapping_sub[2043]  (
        input[4:0] self_i,
        input[4:0] rhs_i,
        output[4:0] output__
    );
    `COCOTB_CODE( core::ops::impl#97::wrapping_sub[2043] )
    logic[4:0] \self ;
    assign \self  = self_i;
    logic[4:0] \rhs ;
    assign \rhs  = rhs_i;
    (* src = "<compiler dir>/core/ops.spade:234,62" *)
    logic[5:0] _e_2443;
    logic[5:0] \bits ;
    (* src = "<compiler dir>/core/ops.spade:235,34" *)
    logic[4:0] _e_2448;
    logic[4:0] _e_2447;
    assign _e_2443 = \self  - \rhs ;
    assign \bits  = _e_2443;
    assign _e_2448 = \bits [4-:5];
    assign _e_2447 = _e_2448;
    assign output__ = _e_2447;
endmodule

`default_nettype none
`endif
