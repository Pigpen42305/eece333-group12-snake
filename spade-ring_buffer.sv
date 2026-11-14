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


module \std::cdc::sync2[2027]  (
        input clk_i,
        input input_i,
        output output__
    );
    `COCOTB_CODE( std::cdc::sync2[2027] )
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

    \std::cdc::sync2[2027]  \sync2_0 (.clk_i(\clk ), .input_i(\input ), .output__(_e_496));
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


module \std::default::default[2034]  (
        output[8:0] output__
    );
    `COCOTB_CODE( std::default::default[2034] )
    (* src = "<compiler dir>/stdlib/default.spade:78,5" *)
    logic[8:0] _e_1020;
    (* src = "<compiler dir>/stdlib/default.spade:78,5" *)

    \ring::impl#47::default  \default_0 (.output__(_e_1020));
    assign output__ = _e_1020;
endmodule


module \std::default::default[2043]  (
        output[179:0] output__
    );
    `COCOTB_CODE( std::default::default[2043] )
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
    logic _e_3119;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3118;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1028;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3131;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3132;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3130;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_1026;
    always @(posedge \clk ) begin
        \old_value  <= \value ;
    end
    assign _e_3119 = {\old_value };
    assign _e_3118 = ~_e_3119;
    assign _e_1028 = _e_3118;
    assign _e_3131 = {\value };
    assign _e_3132 = {_e_1028};
    assign _e_3130 = _e_3131 & _e_3132;
    assign _e_1026 = _e_3130;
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
    logic _e_3145;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3144;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_1035;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3157;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3158;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3156;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_1034;
    always @(posedge \clk ) begin
        \old_value  <= \value ;
    end
    assign _e_3145 = {\value };
    assign _e_3144 = ~_e_3145;
    assign _e_1035 = _e_3144;
    assign _e_3157 = {_e_1035};
    assign _e_3158 = {\old_value };
    assign _e_3156 = _e_3157 & _e_3158;
    assign _e_1034 = _e_3156;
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
    (* src = "src/main.spade:75,9" *)
    logic[8:0] \old ;
    (* src = "src/main.spade:75,9" *)
    logic[4:0] \index ;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_1873;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3177;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3178;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3176;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_1871;
    (* src = "src/main.spade:77,5" *)
    logic[8:0] _e_1870;
    assign \old  = \entry [13:5];
    assign \index  = \entry [4:0];
    assign _e_1873 = \index  == \address ;
    assign _e_3177 = {\enable };
    assign _e_3178 = {_e_1873};
    assign _e_3176 = _e_3177 & _e_3178;
    assign _e_1871 = _e_3176;
    assign _e_1870 = _e_1871 ? \value  : \old ;
    assign output__ = _e_1870;
endmodule


module \ring::ring_buffer  (
        input[1:0] seq,
        input[24:0] inputs,
        output[26:0] outputs
    );
    `COCOTB_CODE( ring::ring_buffer )
    logic[26:0] \outputs_mut ;
    assign outputs = \outputs_mut ;
    (* src = "src/main.spade:114,9" *)
    logic \clk ;
    (* src = "src/main.spade:114,9" *)
    logic \nrst ;
    (* src = "src/main.spade:115,9" *)
    logic[1:0] \op ;
    (* src = "src/main.spade:115,9" *)
    logic[8:0] \wtile ;
    (* src = "src/main.spade:115,9" *)
    logic[4:0] \index ;
    (* src = "src/main.spade:115,9" *)
    logic[8:0] \rtile ;
    (* src = "<compiler dir>/core/ops.spade:301,29" *)
    logic _e_3191;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic _e_3190;
    (* src = "<compiler dir>/core/ops.spade:301,9" *)
    logic \rst ;
    localparam[1:0] _e_1896 = 1;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic \do_push ;
    localparam[1:0] _e_1900 = 2;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic \do_extend ;
    localparam[4:0] _e_1906 = 20;
    (* src = "<compiler dir>/core/ops.spade:500,9" *)
    logic _e_1904;
    (* src = "<compiler dir>/core/ops.spade:343,29" *)
    logic _e_3221;
    (* src = "<compiler dir>/core/ops.spade:343,37" *)
    logic _e_3222;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic _e_3220;
    (* src = "<compiler dir>/core/ops.spade:343,9" *)
    logic \can_extend ;
    (* src = "<compiler dir>/core/ops.spade:387,28" *)
    logic _e_3235;
    (* src = "<compiler dir>/core/ops.spade:387,36" *)
    logic _e_3236;
    (* src = "<compiler dir>/core/ops.spade:387,9" *)
    logic _e_3234;
    (* src = "<compiler dir>/core/ops.spade:387,9" *)
    logic \write_enable ;
    (* src = "src/main.spade:128,21" *)
    logic[4:0] \next_head ;
    localparam[4:0] _e_1918 = 2;
    (* src = "src/main.spade:131,9" *)
    logic[4:0] _e_1920;
    (* src = "src/main.spade:130,14" *)
    reg[4:0] \head ;
    localparam[4:0] _e_1929 = 0;
    (* src = "src/main.spade:140,13" *)
    logic[4:0] _e_1934;
    (* src = "src/main.spade:139,9" *)
    logic[4:0] _e_1931;
    (* src = "src/main.spade:138,14" *)
    reg[4:0] \tail ;
    localparam[4:0] _e_1941 = 3;
    localparam[4:0] _e_1948 = 1;
    (* src = "<compiler dir>/core/ops.spade:675,9" *)
    logic[4:0] _e_1946;
    (* src = "src/main.spade:147,9" *)
    logic[4:0] _e_1943;
    (* src = "src/main.spade:146,14" *)
    reg[4:0] \len ;
    localparam[0:0] _e_1954 = 0;
    localparam[0:0] _e_1959 = 1;
    localparam[0:0] _e_1963 = 0;
    (* src = "src/main.spade:157,16" *)
    logic _e_1960;
    (* src = "src/main.spade:155,9" *)
    logic _e_1956;
    (* src = "src/main.spade:154,14" *)
    reg \prev ;
    localparam[4:0] _e_1967 = 0;
    localparam[4:0] _e_1968 = 1;
    localparam[4:0] _e_1969 = 2;
    localparam[4:0] _e_1970 = 3;
    localparam[4:0] _e_1971 = 4;
    localparam[4:0] _e_1972 = 5;
    localparam[4:0] _e_1973 = 6;
    localparam[4:0] _e_1974 = 7;
    localparam[4:0] _e_1975 = 8;
    localparam[4:0] _e_1976 = 9;
    localparam[4:0] _e_1977 = 10;
    localparam[4:0] _e_1978 = 11;
    localparam[4:0] _e_1979 = 12;
    localparam[4:0] _e_1980 = 13;
    localparam[4:0] _e_1981 = 14;
    localparam[4:0] _e_1982 = 15;
    localparam[4:0] _e_1983 = 16;
    localparam[4:0] _e_1984 = 17;
    localparam[4:0] _e_1985 = 18;
    localparam[4:0] _e_1986 = 19;
    (* src = "src/main.spade:164,34" *)
    logic[99:0] \indices ;
    (* src = "src/main.spade:171,48" *)
    logic[179:0] _e_1991;
    (* src = "src/main.spade:174,17" *)
    logic[179:0] _e_1997;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[179:0] _e_3249;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[89:0] \ll ;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[89:0] \lr ;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[99:0] _e_3251;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[49:0] \rl ;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[49:0] \rr ;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[89:0] _e_3311;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[44:0] ll_n1;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[44:0] lr_n1;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[49:0] _e_3313;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[24:0] rl_n1;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[24:0] rr_n1;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[44:0] _e_3401;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] ll_n2;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[26:0] lr_n2;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[24:0] _e_3403;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rl_n2;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[14:0] rr_n2;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_3518;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n3;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n3;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_3520;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n3;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n3;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_3656;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_3658;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_3655;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] \l ;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_3808;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_3810;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_3807;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] \r ;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] l_n1;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[26:0] _e_3948;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n4;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] lr_n4;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[14:0] _e_3950;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n4;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rr_n4;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_4086;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_4088;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_4085;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n2;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_4244;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n5;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n5;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_4246;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n5;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n5;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_4409;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_4411;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_4408;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n3;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_4588;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_4590;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_4587;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n1;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] r_n2;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[41:0] r_n3;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[69:0] l_n4;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[44:0] _e_4719;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] ll_n6;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[26:0] lr_n6;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[24:0] _e_4721;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rl_n6;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[14:0] rr_n6;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_4836;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n7;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n7;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_4838;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n7;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n7;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_4974;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_4976;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_4973;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n5;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_5126;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_5128;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_5125;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n4;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] l_n6;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[26:0] _e_5266;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n8;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] lr_n8;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[14:0] _e_5268;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n8;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rr_n8;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_5404;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_5406;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_5403;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n7;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_5562;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n9;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n9;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_5564;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n9;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n9;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_5727;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_5729;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_5726;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n8;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_5906;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_5908;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_5905;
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
    logic[89:0] _e_6018;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[44:0] ll_n10;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[44:0] lr_n10;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[49:0] _e_6020;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[24:0] rl_n10;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[24:0] rr_n10;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[44:0] _e_6108;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] ll_n11;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[26:0] lr_n11;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[24:0] _e_6110;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rl_n11;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[14:0] rr_n11;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_6225;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n12;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n12;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_6227;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n12;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n12;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_6363;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_6365;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_6362;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n10;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_6515;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_6517;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_6514;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n9;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] l_n11;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[26:0] _e_6655;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n13;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] lr_n13;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[14:0] _e_6657;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n13;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rr_n13;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_6793;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_6795;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_6792;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n12;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_6951;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n14;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n14;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_6953;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n14;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n14;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_7116;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_7118;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_7115;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n13;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_7295;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_7297;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_7294;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n10;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] r_n11;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[41:0] r_n12;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[69:0] l_n14;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[44:0] _e_7426;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] ll_n15;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[26:0] lr_n15;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[24:0] _e_7428;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rl_n15;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[14:0] rr_n15;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_7543;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n16;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n16;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_7545;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n16;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n16;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_7681;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_7683;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_7680;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n15;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_7833;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_7835;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_7832;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] r_n13;
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)
    logic[27:0] l_n16;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[26:0] _e_7973;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n17;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[17:0] lr_n17;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[14:0] _e_7975;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n17;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[9:0] rr_n17;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_8111;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_8113;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_8110;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n17;
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)
    logic[17:0] _e_8269;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] ll_n18;
    (* src = "<compiler dir>/stdlib/array.spade:354,21" *)
    logic[8:0] lr_n18;
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)
    logic[9:0] _e_8271;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rl_n18;
    (* src = "<compiler dir>/stdlib/array.spade:355,21" *)
    logic[4:0] rr_n18;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_8434;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_8436;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_8433;
    (* src = "<compiler dir>/stdlib/array.spade:352,18" *)
    logic[13:0] l_n18;
    (* src = "<compiler dir>/stdlib/array.spade:352,20" *)
    logic[8:0] _e_8613;
    (* src = "<compiler dir>/stdlib/array.spade:352,29" *)
    logic[4:0] _e_8615;
    (* src = "<compiler dir>/stdlib/array.spade:352,19" *)
    logic[13:0] _e_8612;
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
    (* src = "src/main.spade:177,26" *)
    logic[14:0] _e_2000;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[279:0] _e_8681;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[139:0] l_n19;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[139:0] r_n19;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[139:0] _e_8712;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[69:0] l_n20;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[69:0] r_n20;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[69:0] _e_8755;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] l_n21;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[41:0] r_n21;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_8810;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n22;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n22;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_8875;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_8874;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_8873;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n1;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_8949;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_8948;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_8947;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n2;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n3;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[41:0] _e_9019;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n23;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] r_n23;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9084;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9083;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9082;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n4;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_9160;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n24;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n24;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9237;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9236;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9235;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n5;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9323;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9322;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9321;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n6;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n7;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[26:0] result_n8;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[44:0] result_n9;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[69:0] _e_9393;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] l_n25;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[41:0] r_n25;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_9448;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n26;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n26;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9513;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9512;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9511;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n10;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9587;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9586;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9585;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n11;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n12;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[41:0] _e_9657;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n27;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] r_n27;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9722;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9721;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9720;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n13;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_9798;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n28;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n28;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9875;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9874;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9873;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n14;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_9961;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_9960;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_9959;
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
    logic[139:0] _e_10025;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[69:0] l_n29;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[69:0] r_n29;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[69:0] _e_10068;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] l_n30;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[41:0] r_n30;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_10123;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n31;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n31;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10188;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10187;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10186;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n20;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10262;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10261;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10260;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n21;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n22;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[41:0] _e_10332;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n32;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] r_n32;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10397;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10396;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10395;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n23;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_10473;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n33;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n33;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10550;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10549;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10548;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n24;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10636;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10635;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10634;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n25;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n26;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[26:0] result_n27;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[44:0] result_n28;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[69:0] _e_10706;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] l_n34;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[41:0] r_n34;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_10761;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n35;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n35;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10826;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10825;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10824;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n29;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_10900;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_10899;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_10898;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n30;
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)
    logic[17:0] result_n31;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[41:0] _e_10970;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n36;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[27:0] r_n36;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_11035;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_11034;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_11033;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n32;
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)
    logic[27:0] _e_11111;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] l_n37;
    (* src = "<compiler dir>/stdlib/array.spade:237,21" *)
    logic[13:0] r_n37;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_11188;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_11187;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_11186;
    (* src = "<compiler dir>/stdlib/array.spade:235,18" *)
    logic[8:0] result_n33;
    (* src = "<compiler dir>/stdlib/array.spade:235,27" *)
    logic[13:0] _e_11274;
    (* src = "<compiler dir>/stdlib/array.spade:235,26" *)
    logic[13:0] _e_11273;
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)
    logic[8:0] _e_11272;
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
    (* src = "src/main.spade:172,9" *)
    logic[179:0] _e_1993;
    (* src = "src/main.spade:171,14" *)
    reg[179:0] \buffer ;
    (* src = "src/main.spade:189,39" *)
    logic[8:0] _e_2013;
    (* src = "src/main.spade:191,13" *)
    logic[179:0] _e_2019;
    (* src = "src/main.spade:191,13" *)
    logic[8:0] _e_2018;
    (* src = "src/main.spade:190,9" *)
    logic[8:0] _e_2015;
    (* src = "src/main.spade:189,14" *)
    reg[8:0] \removed ;
    (* src = "<compiler dir>/core/ops.spade:500,9" *)
    logic \valid ;
    localparam[4:0] _e_2034 = 0;
    (* src = "src/main.spade:200,9" *)
    logic[4:0] \safe_index ;
    (* src = "src/main.spade:207,19" *)
    logic[4:0] \address ;
    (* src = "src/main.spade:208,21" *)
    logic[179:0] _e_2041;
    (* src = "src/main.spade:208,21" *)
    logic[8:0] \read_tile ;
    (* src = "src/main.spade:216,17" *)
    logic[8:0] _e_2054;
    (* src = "src/main.spade:213,13" *)
    logic[8:0] _e_2049;
    localparam[4:0] _e_2061 = 20;
    (* src = "<compiler dir>/core/ops.spade:53,9" *)
    logic _e_2059;
    (* src = "src/main.spade:210,19" *)
    logic[26:0] _e_2046;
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
    assign \op  = \inputs [24:23];
    assign \wtile  = \inputs [22:14];
    assign \index  = \inputs [13:9];
    assign \rtile  = \inputs [8:0];
    assign _e_3191 = {\nrst };
    assign _e_3190 = ~_e_3191;
    assign \rst  = _e_3190;
    assign \do_push  = \op  == _e_1896;
    assign \do_extend  = \op  == _e_1900;
    assign _e_1904 = \len  < _e_1906;
    assign _e_3221 = {\do_extend };
    assign _e_3222 = {_e_1904};
    assign _e_3220 = _e_3221 & _e_3222;
    assign \can_extend  = _e_3220;
    assign _e_3235 = {\do_push };
    assign _e_3236 = {\can_extend };
    assign _e_3234 = _e_3235 | _e_3236;
    assign \write_enable  = _e_3234;
    (* src = "src/main.spade:128,21" *)

    \ring::impl#46::inc  \inc_0 (.self_i(\head ), .output__(\next_head ));
    assign _e_1920 = \write_enable  ? \next_head  : \head ;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \head  <= _e_1918;
        end
        else begin
            \head  <= _e_1920;
        end
    end
    (* src = "src/main.spade:140,13" *)

    \ring::impl#46::inc  \inc_1 (.self_i(\tail ), .output__(_e_1934));
    assign _e_1931 = \do_push  ? _e_1934 : \tail ;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \tail  <= _e_1929;
        end
        else begin
            \tail  <= _e_1931;
        end
    end
    (* src = "<compiler dir>/core/ops.spade:675,9" *)

    \core::ops::impl#95::wrapping_add[2037]  \wrapping_add_0 (.self_i(\len ), .rhs_i(_e_1948), .output__(_e_1946));
    assign _e_1943 = \can_extend  ? _e_1946 : \len ;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \len  <= _e_1941;
        end
        else begin
            \len  <= _e_1943;
        end
    end
    assign _e_1960 = \can_extend  ? _e_1963 : \prev ;
    assign _e_1956 = \do_push  ? _e_1959 : _e_1960;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \prev  <= _e_1954;
        end
        else begin
            \prev  <= _e_1956;
        end
    end
    assign \indices  = {_e_1986, _e_1985, _e_1984, _e_1983, _e_1982, _e_1981, _e_1980, _e_1979, _e_1978, _e_1977, _e_1976, _e_1975, _e_1974, _e_1973, _e_1972, _e_1971, _e_1970, _e_1969, _e_1968, _e_1967};
    (* src = "src/main.spade:171,48" *)

    \std::default::default[2043]  \default_0 (.output__(_e_1991));
    assign _e_1997 = \buffer [179:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2051]  \split_at_0 (.self_i(_e_1997), .output__(_e_3249));
    assign \ll  = _e_3249[179:90];
    assign \lr  = _e_3249[89:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2052]  \split_at_1 (.self_i(\indices ), .output__(_e_3251));
    assign \rl  = _e_3251[99:50];
    assign \rr  = _e_3251[49:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2058]  \split_at_2 (.self_i(\ll ), .output__(_e_3311));
    assign ll_n1 = _e_3311[89:45];
    assign lr_n1 = _e_3311[44:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2059]  \split_at_3 (.self_i(\rl ), .output__(_e_3313));
    assign rl_n1 = _e_3313[49:25];
    assign rr_n1 = _e_3313[24:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2068]  \split_at_4 (.self_i(ll_n1), .output__(_e_3401));
    assign ll_n2 = _e_3401[44:27];
    assign lr_n2 = _e_3401[26:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2069]  \split_at_5 (.self_i(rl_n1), .output__(_e_3403));
    assign rl_n2 = _e_3403[24:15];
    assign rr_n2 = _e_3403[14:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2090]  \split_at_6 (.self_i(ll_n2), .output__(_e_3518));
    assign ll_n3 = _e_3518[17:9];
    assign lr_n3 = _e_3518[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2091]  \split_at_7 (.self_i(rl_n2), .output__(_e_3520));
    assign rl_n3 = _e_3520[9:5];
    assign rr_n3 = _e_3520[4:0];
    assign _e_3656 = ll_n3;
    assign _e_3658 = rl_n3;
    assign _e_3655 = {_e_3656, _e_3658};
    assign \l  = {_e_3655};
    assign _e_3808 = lr_n3;
    assign _e_3810 = rr_n3;
    assign _e_3807 = {_e_3808, _e_3810};
    assign \r  = {_e_3807};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2094]  \concat_0 (.self_i(\l ), .other_i(\r ), .output__(l_n1));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_8 (.self_i(lr_n2), .output__(_e_3948));
    assign ll_n4 = _e_3948[26:18];
    assign lr_n4 = _e_3948[17:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2082]  \split_at_9 (.self_i(rr_n2), .output__(_e_3950));
    assign rl_n4 = _e_3950[14:10];
    assign rr_n4 = _e_3950[9:0];
    assign _e_4086 = ll_n4;
    assign _e_4088 = rl_n4;
    assign _e_4085 = {_e_4086, _e_4088};
    assign l_n2 = {_e_4085};
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2090]  \split_at_10 (.self_i(lr_n4), .output__(_e_4244));
    assign ll_n5 = _e_4244[17:9];
    assign lr_n5 = _e_4244[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2091]  \split_at_11 (.self_i(rr_n4), .output__(_e_4246));
    assign rl_n5 = _e_4246[9:5];
    assign rr_n5 = _e_4246[4:0];
    assign _e_4409 = ll_n5;
    assign _e_4411 = rl_n5;
    assign _e_4408 = {_e_4409, _e_4411};
    assign l_n3 = {_e_4408};
    assign _e_4588 = lr_n5;
    assign _e_4590 = rr_n5;
    assign _e_4587 = {_e_4588, _e_4590};
    assign r_n1 = {_e_4587};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2094]  \concat_1 (.self_i(l_n3), .other_i(r_n1), .output__(r_n2));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2084]  \concat_2 (.self_i(l_n2), .other_i(r_n2), .output__(r_n3));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2072]  \concat_3 (.self_i(l_n1), .other_i(r_n3), .output__(l_n4));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2068]  \split_at_12 (.self_i(lr_n1), .output__(_e_4719));
    assign ll_n6 = _e_4719[44:27];
    assign lr_n6 = _e_4719[26:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2069]  \split_at_13 (.self_i(rr_n1), .output__(_e_4721));
    assign rl_n6 = _e_4721[24:15];
    assign rr_n6 = _e_4721[14:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2090]  \split_at_14 (.self_i(ll_n6), .output__(_e_4836));
    assign ll_n7 = _e_4836[17:9];
    assign lr_n7 = _e_4836[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2091]  \split_at_15 (.self_i(rl_n6), .output__(_e_4838));
    assign rl_n7 = _e_4838[9:5];
    assign rr_n7 = _e_4838[4:0];
    assign _e_4974 = ll_n7;
    assign _e_4976 = rl_n7;
    assign _e_4973 = {_e_4974, _e_4976};
    assign l_n5 = {_e_4973};
    assign _e_5126 = lr_n7;
    assign _e_5128 = rr_n7;
    assign _e_5125 = {_e_5126, _e_5128};
    assign r_n4 = {_e_5125};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2094]  \concat_4 (.self_i(l_n5), .other_i(r_n4), .output__(l_n6));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_16 (.self_i(lr_n6), .output__(_e_5266));
    assign ll_n8 = _e_5266[26:18];
    assign lr_n8 = _e_5266[17:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2082]  \split_at_17 (.self_i(rr_n6), .output__(_e_5268));
    assign rl_n8 = _e_5268[14:10];
    assign rr_n8 = _e_5268[9:0];
    assign _e_5404 = ll_n8;
    assign _e_5406 = rl_n8;
    assign _e_5403 = {_e_5404, _e_5406};
    assign l_n7 = {_e_5403};
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2090]  \split_at_18 (.self_i(lr_n8), .output__(_e_5562));
    assign ll_n9 = _e_5562[17:9];
    assign lr_n9 = _e_5562[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2091]  \split_at_19 (.self_i(rr_n8), .output__(_e_5564));
    assign rl_n9 = _e_5564[9:5];
    assign rr_n9 = _e_5564[4:0];
    assign _e_5727 = ll_n9;
    assign _e_5729 = rl_n9;
    assign _e_5726 = {_e_5727, _e_5729};
    assign l_n8 = {_e_5726};
    assign _e_5906 = lr_n9;
    assign _e_5908 = rr_n9;
    assign _e_5905 = {_e_5906, _e_5908};
    assign r_n5 = {_e_5905};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2094]  \concat_5 (.self_i(l_n8), .other_i(r_n5), .output__(r_n6));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2084]  \concat_6 (.self_i(l_n7), .other_i(r_n6), .output__(r_n7));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2072]  \concat_7 (.self_i(l_n6), .other_i(r_n7), .output__(r_n8));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2061]  \concat_8 (.self_i(l_n4), .other_i(r_n8), .output__(l_n9));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2058]  \split_at_20 (.self_i(\lr ), .output__(_e_6018));
    assign ll_n10 = _e_6018[89:45];
    assign lr_n10 = _e_6018[44:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2059]  \split_at_21 (.self_i(\rr ), .output__(_e_6020));
    assign rl_n10 = _e_6020[49:25];
    assign rr_n10 = _e_6020[24:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2068]  \split_at_22 (.self_i(ll_n10), .output__(_e_6108));
    assign ll_n11 = _e_6108[44:27];
    assign lr_n11 = _e_6108[26:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2069]  \split_at_23 (.self_i(rl_n10), .output__(_e_6110));
    assign rl_n11 = _e_6110[24:15];
    assign rr_n11 = _e_6110[14:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2090]  \split_at_24 (.self_i(ll_n11), .output__(_e_6225));
    assign ll_n12 = _e_6225[17:9];
    assign lr_n12 = _e_6225[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2091]  \split_at_25 (.self_i(rl_n11), .output__(_e_6227));
    assign rl_n12 = _e_6227[9:5];
    assign rr_n12 = _e_6227[4:0];
    assign _e_6363 = ll_n12;
    assign _e_6365 = rl_n12;
    assign _e_6362 = {_e_6363, _e_6365};
    assign l_n10 = {_e_6362};
    assign _e_6515 = lr_n12;
    assign _e_6517 = rr_n12;
    assign _e_6514 = {_e_6515, _e_6517};
    assign r_n9 = {_e_6514};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2094]  \concat_9 (.self_i(l_n10), .other_i(r_n9), .output__(l_n11));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_26 (.self_i(lr_n11), .output__(_e_6655));
    assign ll_n13 = _e_6655[26:18];
    assign lr_n13 = _e_6655[17:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2082]  \split_at_27 (.self_i(rr_n11), .output__(_e_6657));
    assign rl_n13 = _e_6657[14:10];
    assign rr_n13 = _e_6657[9:0];
    assign _e_6793 = ll_n13;
    assign _e_6795 = rl_n13;
    assign _e_6792 = {_e_6793, _e_6795};
    assign l_n12 = {_e_6792};
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2090]  \split_at_28 (.self_i(lr_n13), .output__(_e_6951));
    assign ll_n14 = _e_6951[17:9];
    assign lr_n14 = _e_6951[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2091]  \split_at_29 (.self_i(rr_n13), .output__(_e_6953));
    assign rl_n14 = _e_6953[9:5];
    assign rr_n14 = _e_6953[4:0];
    assign _e_7116 = ll_n14;
    assign _e_7118 = rl_n14;
    assign _e_7115 = {_e_7116, _e_7118};
    assign l_n13 = {_e_7115};
    assign _e_7295 = lr_n14;
    assign _e_7297 = rr_n14;
    assign _e_7294 = {_e_7295, _e_7297};
    assign r_n10 = {_e_7294};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2094]  \concat_10 (.self_i(l_n13), .other_i(r_n10), .output__(r_n11));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2084]  \concat_11 (.self_i(l_n12), .other_i(r_n11), .output__(r_n12));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2072]  \concat_12 (.self_i(l_n11), .other_i(r_n12), .output__(l_n14));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2068]  \split_at_30 (.self_i(lr_n10), .output__(_e_7426));
    assign ll_n15 = _e_7426[44:27];
    assign lr_n15 = _e_7426[26:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2069]  \split_at_31 (.self_i(rr_n10), .output__(_e_7428));
    assign rl_n15 = _e_7428[24:15];
    assign rr_n15 = _e_7428[14:0];
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2090]  \split_at_32 (.self_i(ll_n15), .output__(_e_7543));
    assign ll_n16 = _e_7543[17:9];
    assign lr_n16 = _e_7543[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2091]  \split_at_33 (.self_i(rl_n15), .output__(_e_7545));
    assign rl_n16 = _e_7545[9:5];
    assign rr_n16 = _e_7545[4:0];
    assign _e_7681 = ll_n16;
    assign _e_7683 = rl_n16;
    assign _e_7680 = {_e_7681, _e_7683};
    assign l_n15 = {_e_7680};
    assign _e_7833 = lr_n16;
    assign _e_7835 = rr_n16;
    assign _e_7832 = {_e_7833, _e_7835};
    assign r_n13 = {_e_7832};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2094]  \concat_13 (.self_i(l_n15), .other_i(r_n13), .output__(l_n16));
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2081]  \split_at_34 (.self_i(lr_n15), .output__(_e_7973));
    assign ll_n17 = _e_7973[26:18];
    assign lr_n17 = _e_7973[17:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2082]  \split_at_35 (.self_i(rr_n15), .output__(_e_7975));
    assign rl_n17 = _e_7975[14:10];
    assign rr_n17 = _e_7975[9:0];
    assign _e_8111 = ll_n17;
    assign _e_8113 = rl_n17;
    assign _e_8110 = {_e_8111, _e_8113};
    assign l_n17 = {_e_8110};
    (* src = "<compiler dir>/stdlib/array.spade:354,32" *)

    \std::array::impl#0::split_at[2090]  \split_at_36 (.self_i(lr_n17), .output__(_e_8269));
    assign ll_n18 = _e_8269[17:9];
    assign lr_n18 = _e_8269[8:0];
    (* src = "<compiler dir>/stdlib/array.spade:355,32" *)

    \std::array::impl#0::split_at[2091]  \split_at_37 (.self_i(rr_n17), .output__(_e_8271));
    assign rl_n18 = _e_8271[9:5];
    assign rr_n18 = _e_8271[4:0];
    assign _e_8434 = ll_n18;
    assign _e_8436 = rl_n18;
    assign _e_8433 = {_e_8434, _e_8436};
    assign l_n18 = {_e_8433};
    assign _e_8613 = lr_n18;
    assign _e_8615 = rr_n18;
    assign _e_8612 = {_e_8613, _e_8615};
    assign r_n14 = {_e_8612};
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2094]  \concat_14 (.self_i(l_n18), .other_i(r_n14), .output__(r_n15));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2084]  \concat_15 (.self_i(l_n17), .other_i(r_n15), .output__(r_n16));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2072]  \concat_16 (.self_i(l_n16), .other_i(r_n16), .output__(r_n17));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2061]  \concat_17 (.self_i(l_n14), .other_i(r_n17), .output__(r_n18));
    (* src = "<compiler dir>/stdlib/array.spade:360,17" *)

    \std::array::impl#0::concat[2054]  \concat_18 (.self_i(l_n9), .other_i(r_n18), .output__(\result ));
    assign _e_2000 = {\next_head , \wtile , \write_enable };
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2063]  \split_at_38 (.self_i(\result ), .output__(_e_8681));
    assign l_n19 = _e_8681[279:140];
    assign r_n19 = _e_8681[139:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2074]  \split_at_39 (.self_i(l_n19), .output__(_e_8712));
    assign l_n20 = _e_8712[139:70];
    assign r_n20 = _e_8712[69:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2085]  \split_at_40 (.self_i(l_n20), .output__(_e_8755));
    assign l_n21 = _e_8755[69:42];
    assign r_n21 = _e_8755[41:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2096]  \split_at_41 (.self_i(l_n21), .output__(_e_8810));
    assign l_n22 = _e_8810[27:14];
    assign r_n22 = _e_8810[13:0];
    assign _e_8875 = l_n22;
    assign _e_8874 = {_e_8875};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_0 (.self_i(_e_2000), .args_i(_e_8874), .output__(_e_8873));
    assign result_n1 = {_e_8873};
    assign _e_8949 = r_n22;
    assign _e_8948 = {_e_8949};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_1 (.self_i(_e_2000), .args_i(_e_8948), .output__(_e_8947));
    assign result_n2 = {_e_8947};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2098]  \concat_19 (.self_i(result_n1), .other_i(result_n2), .output__(result_n3));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2100]  \split_at_42 (.self_i(r_n21), .output__(_e_9019));
    assign l_n23 = _e_9019[41:28];
    assign r_n23 = _e_9019[27:0];
    assign _e_9084 = l_n23;
    assign _e_9083 = {_e_9084};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_2 (.self_i(_e_2000), .args_i(_e_9083), .output__(_e_9082));
    assign result_n4 = {_e_9082};
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2096]  \split_at_43 (.self_i(r_n23), .output__(_e_9160));
    assign l_n24 = _e_9160[27:14];
    assign r_n24 = _e_9160[13:0];
    assign _e_9237 = l_n24;
    assign _e_9236 = {_e_9237};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_3 (.self_i(_e_2000), .args_i(_e_9236), .output__(_e_9235));
    assign result_n5 = {_e_9235};
    assign _e_9323 = r_n24;
    assign _e_9322 = {_e_9323};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_4 (.self_i(_e_2000), .args_i(_e_9322), .output__(_e_9321));
    assign result_n6 = {_e_9321};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2098]  \concat_20 (.self_i(result_n5), .other_i(result_n6), .output__(result_n7));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2101]  \concat_21 (.self_i(result_n4), .other_i(result_n7), .output__(result_n8));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2089]  \concat_22 (.self_i(result_n3), .other_i(result_n8), .output__(result_n9));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2085]  \split_at_44 (.self_i(r_n20), .output__(_e_9393));
    assign l_n25 = _e_9393[69:42];
    assign r_n25 = _e_9393[41:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2096]  \split_at_45 (.self_i(l_n25), .output__(_e_9448));
    assign l_n26 = _e_9448[27:14];
    assign r_n26 = _e_9448[13:0];
    assign _e_9513 = l_n26;
    assign _e_9512 = {_e_9513};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_5 (.self_i(_e_2000), .args_i(_e_9512), .output__(_e_9511));
    assign result_n10 = {_e_9511};
    assign _e_9587 = r_n26;
    assign _e_9586 = {_e_9587};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_6 (.self_i(_e_2000), .args_i(_e_9586), .output__(_e_9585));
    assign result_n11 = {_e_9585};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2098]  \concat_23 (.self_i(result_n10), .other_i(result_n11), .output__(result_n12));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2100]  \split_at_46 (.self_i(r_n25), .output__(_e_9657));
    assign l_n27 = _e_9657[41:28];
    assign r_n27 = _e_9657[27:0];
    assign _e_9722 = l_n27;
    assign _e_9721 = {_e_9722};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_7 (.self_i(_e_2000), .args_i(_e_9721), .output__(_e_9720));
    assign result_n13 = {_e_9720};
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2096]  \split_at_47 (.self_i(r_n27), .output__(_e_9798));
    assign l_n28 = _e_9798[27:14];
    assign r_n28 = _e_9798[13:0];
    assign _e_9875 = l_n28;
    assign _e_9874 = {_e_9875};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_8 (.self_i(_e_2000), .args_i(_e_9874), .output__(_e_9873));
    assign result_n14 = {_e_9873};
    assign _e_9961 = r_n28;
    assign _e_9960 = {_e_9961};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_9 (.self_i(_e_2000), .args_i(_e_9960), .output__(_e_9959));
    assign result_n15 = {_e_9959};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2098]  \concat_24 (.self_i(result_n14), .other_i(result_n15), .output__(result_n16));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2101]  \concat_25 (.self_i(result_n13), .other_i(result_n16), .output__(result_n17));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2089]  \concat_26 (.self_i(result_n12), .other_i(result_n17), .output__(result_n18));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2077]  \concat_27 (.self_i(result_n9), .other_i(result_n18), .output__(result_n19));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2074]  \split_at_48 (.self_i(r_n19), .output__(_e_10025));
    assign l_n29 = _e_10025[139:70];
    assign r_n29 = _e_10025[69:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2085]  \split_at_49 (.self_i(l_n29), .output__(_e_10068));
    assign l_n30 = _e_10068[69:42];
    assign r_n30 = _e_10068[41:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2096]  \split_at_50 (.self_i(l_n30), .output__(_e_10123));
    assign l_n31 = _e_10123[27:14];
    assign r_n31 = _e_10123[13:0];
    assign _e_10188 = l_n31;
    assign _e_10187 = {_e_10188};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_10 (.self_i(_e_2000), .args_i(_e_10187), .output__(_e_10186));
    assign result_n20 = {_e_10186};
    assign _e_10262 = r_n31;
    assign _e_10261 = {_e_10262};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_11 (.self_i(_e_2000), .args_i(_e_10261), .output__(_e_10260));
    assign result_n21 = {_e_10260};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2098]  \concat_28 (.self_i(result_n20), .other_i(result_n21), .output__(result_n22));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2100]  \split_at_51 (.self_i(r_n30), .output__(_e_10332));
    assign l_n32 = _e_10332[41:28];
    assign r_n32 = _e_10332[27:0];
    assign _e_10397 = l_n32;
    assign _e_10396 = {_e_10397};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_12 (.self_i(_e_2000), .args_i(_e_10396), .output__(_e_10395));
    assign result_n23 = {_e_10395};
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2096]  \split_at_52 (.self_i(r_n32), .output__(_e_10473));
    assign l_n33 = _e_10473[27:14];
    assign r_n33 = _e_10473[13:0];
    assign _e_10550 = l_n33;
    assign _e_10549 = {_e_10550};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_13 (.self_i(_e_2000), .args_i(_e_10549), .output__(_e_10548));
    assign result_n24 = {_e_10548};
    assign _e_10636 = r_n33;
    assign _e_10635 = {_e_10636};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_14 (.self_i(_e_2000), .args_i(_e_10635), .output__(_e_10634));
    assign result_n25 = {_e_10634};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2098]  \concat_29 (.self_i(result_n24), .other_i(result_n25), .output__(result_n26));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2101]  \concat_30 (.self_i(result_n23), .other_i(result_n26), .output__(result_n27));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2089]  \concat_31 (.self_i(result_n22), .other_i(result_n27), .output__(result_n28));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2085]  \split_at_53 (.self_i(r_n29), .output__(_e_10706));
    assign l_n34 = _e_10706[69:42];
    assign r_n34 = _e_10706[41:0];
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2096]  \split_at_54 (.self_i(l_n34), .output__(_e_10761));
    assign l_n35 = _e_10761[27:14];
    assign r_n35 = _e_10761[13:0];
    assign _e_10826 = l_n35;
    assign _e_10825 = {_e_10826};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_15 (.self_i(_e_2000), .args_i(_e_10825), .output__(_e_10824));
    assign result_n29 = {_e_10824};
    assign _e_10900 = r_n35;
    assign _e_10899 = {_e_10900};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_16 (.self_i(_e_2000), .args_i(_e_10899), .output__(_e_10898));
    assign result_n30 = {_e_10898};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2098]  \concat_32 (.self_i(result_n29), .other_i(result_n30), .output__(result_n31));
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2100]  \split_at_55 (.self_i(r_n34), .output__(_e_10970));
    assign l_n36 = _e_10970[41:28];
    assign r_n36 = _e_10970[27:0];
    assign _e_11035 = l_n36;
    assign _e_11034 = {_e_11035};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_17 (.self_i(_e_2000), .args_i(_e_11034), .output__(_e_11033));
    assign result_n32 = {_e_11033};
    (* src = "<compiler dir>/stdlib/array.spade:237,30" *)

    \std::array::impl#0::split_at[2096]  \split_at_56 (.self_i(r_n36), .output__(_e_11111));
    assign l_n37 = _e_11111[27:14];
    assign r_n37 = _e_11111[13:0];
    assign _e_11188 = l_n37;
    assign _e_11187 = {_e_11188};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_18 (.self_i(_e_2000), .args_i(_e_11187), .output__(_e_11186));
    assign result_n33 = {_e_11186};
    assign _e_11274 = r_n37;
    assign _e_11273 = {_e_11274};
    (* src = "<compiler dir>/stdlib/array.spade:235,19" *)

    \ring::impl#49::call[2102]  \call_19 (.self_i(_e_2000), .args_i(_e_11273), .output__(_e_11272));
    assign result_n34 = {_e_11272};
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2098]  \concat_33 (.self_i(result_n33), .other_i(result_n34), .output__(result_n35));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2101]  \concat_34 (.self_i(result_n32), .other_i(result_n35), .output__(result_n36));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2089]  \concat_35 (.self_i(result_n31), .other_i(result_n36), .output__(result_n37));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2077]  \concat_36 (.self_i(result_n28), .other_i(result_n37), .output__(result_n38));
    (* src = "<compiler dir>/stdlib/array.spade:238,17" *)

    \std::array::impl#0::concat[2065]  \concat_37 (.self_i(result_n19), .other_i(result_n38), .output__(result_n39));
    assign _e_1993 = {result_n39};
    always @(posedge \clk ) begin
        if (\rst ) begin
            \buffer  <= _e_1991;
        end
        else begin
            \buffer  <= _e_1993;
        end
    end
    (* src = "src/main.spade:189,39" *)

    \std::default::default[2034]  \default_1 (.output__(_e_2013));
    assign _e_2019 = \buffer [179:0];
    assign _e_2018 = _e_2019[\tail  * 9+:9];
    assign _e_2015 = \do_push  ? _e_2018 : \removed ;
    always @(posedge \clk ) begin
        if (\rst ) begin
            \removed  <= _e_2013;
        end
        else begin
            \removed  <= _e_2015;
        end
    end
    assign \valid  = \index  < \len ;
    assign \safe_index  = \valid  ? \index  : _e_2034;
    (* src = "src/main.spade:207,19" *)

    \ring::impl#46::sub  \sub_0 (.self_i(\head ), .other_i(\safe_index ), .output__(\address ));
    assign _e_2041 = \buffer [179:0];
    assign \read_tile  = _e_2041[\address  * 9+:9];
    (* src = "src/main.spade:216,17" *)

    \std::default::default[2034]  \default_2 (.output__(_e_2054));
    assign _e_2049 = \valid  ? \rtile  : _e_2054;
    assign _e_2059 = \len  == _e_2061;
    assign _e_2046 = {\valid , _e_2049, \prev , \head , \tail , \len , _e_2059};
    assign \outputs_mut  = _e_2046;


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


module \std::array::impl#0::concat[2098]  (
        input[8:0] self_i,
        input[8:0] other_i,
        output[17:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2098] )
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


module \std::array::impl#0::concat[2094]  (
        input[13:0] self_i,
        input[13:0] other_i,
        output[27:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2094] )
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


module \std::array::impl#0::concat[2101]  (
        input[8:0] self_i,
        input[17:0] other_i,
        output[26:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2101] )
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


module \std::array::impl#0::concat[2084]  (
        input[13:0] self_i,
        input[27:0] other_i,
        output[41:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2084] )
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


module \std::array::impl#0::concat[2089]  (
        input[17:0] self_i,
        input[26:0] other_i,
        output[44:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2089] )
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


module \std::array::impl#0::concat[2072]  (
        input[27:0] self_i,
        input[41:0] other_i,
        output[69:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2072] )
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


module \std::array::impl#0::concat[2077]  (
        input[44:0] self_i,
        input[44:0] other_i,
        output[89:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2077] )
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


module \std::array::impl#0::concat[2061]  (
        input[69:0] self_i,
        input[69:0] other_i,
        output[139:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2061] )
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


module \std::array::impl#0::concat[2065]  (
        input[89:0] self_i,
        input[89:0] other_i,
        output[179:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2065] )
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


module \std::array::impl#0::concat[2054]  (
        input[139:0] self_i,
        input[139:0] other_i,
        output[279:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2054] )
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


module \std::array::impl#0::concat[2035]  (
        input[26:0] self_i,
        input[152:0] other_i,
        output[179:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::concat[2035] )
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


module \std::array::impl#0::split_at[2090]  (
        input[17:0] self_i,
        output[17:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2090] )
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


module \std::array::impl#0::split_at[2081]  (
        input[26:0] self_i,
        output[26:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2081] )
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


module \std::array::impl#0::split_at[2091]  (
        input[9:0] self_i,
        output[9:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2091] )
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


module \std::array::impl#0::split_at[2082]  (
        input[14:0] self_i,
        output[14:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2082] )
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


module \std::array::impl#0::split_at[2096]  (
        input[27:0] self_i,
        output[27:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2096] )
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


module \std::array::impl#0::split_at[2100]  (
        input[41:0] self_i,
        output[41:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2100] )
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


module \std::array::impl#0::split_at[2068]  (
        input[44:0] self_i,
        output[44:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2068] )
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


module \std::array::impl#0::split_at[2069]  (
        input[24:0] self_i,
        output[24:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2069] )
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


module \std::array::impl#0::split_at[2085]  (
        input[69:0] self_i,
        output[69:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2085] )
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


module \std::array::impl#0::split_at[2059]  (
        input[49:0] self_i,
        output[49:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2059] )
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


module \std::array::impl#0::split_at[2074]  (
        input[139:0] self_i,
        output[139:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2074] )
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


module \std::array::impl#0::split_at[2051]  (
        input[179:0] self_i,
        output[179:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2051] )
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


module \std::array::impl#0::split_at[2052]  (
        input[99:0] self_i,
        output[99:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2052] )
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


module \std::array::impl#0::split_at[2063]  (
        input[279:0] self_i,
        output[279:0] output__
    );
    `COCOTB_CODE( std::array::impl#0::split_at[2063] )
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

    \core::ops::impl#95::wrapping_add[2037]  \wrapping_add_0 (.self_i(\self ), .rhs_i(_e_1829), .output__(_e_1827));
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

    \core::ops::impl#97::wrapping_sub[2039]  \wrapping_sub_0 (.self_i(\self ), .rhs_i(\other ), .output__(_e_1836));
    (* src = "<compiler dir>/core/ops.spade:675,9" *)

    \core::ops::impl#95::wrapping_add[2037]  \wrapping_add_0 (.self_i(\self ), .rhs_i(_e_1843), .output__(_e_1841));
    (* src = "<compiler dir>/core/ops.spade:680,9" *)

    \core::ops::impl#97::wrapping_sub[2039]  \wrapping_sub_1 (.self_i(_e_1841), .rhs_i(\other ), .output__(_e_1840));
    assign _e_1831 = _e_1832 ? _e_1836 : _e_1840;
    assign output__ = _e_1831;
endmodule


module \ring::impl#47::default  (
        output[8:0] output__
    );
    `COCOTB_CODE( ring::impl#47::default )
    localparam[4:0] _e_1847 = 0;
    localparam[3:0] _e_1848 = 0;
    (* src = "src/main.spade:36,9" *)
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
    (* src = "src/main.spade:60,17" *)
    logic[8:0] _e_1853;
    localparam[4:0] _e_1857 = 9;
    localparam[3:0] _e_1858 = 4;
    (* src = "src/main.spade:61,17" *)
    logic[8:0] _e_1856;
    localparam[4:0] _e_1860 = 8;
    localparam[3:0] _e_1861 = 4;
    (* src = "src/main.spade:62,17" *)
    logic[8:0] _e_1859;
    (* src = "src/main.spade:59,20" *)
    logic[26:0] _e_1852;
    (* src = "src/main.spade:63,23" *)
    logic[8:0] _e_1863;
    (* src = "src/main.spade:63,22" *)
    logic[152:0] _e_1862;
    (* src = "src/main.spade:59,20" *)
    logic[179:0] _e_1851;
    (* src = "src/main.spade:58,9" *)
    logic[179:0] _e_1850;
    assign _e_1853 = {_e_1854, _e_1855};
    assign _e_1856 = {_e_1857, _e_1858};
    assign _e_1859 = {_e_1860, _e_1861};
    assign _e_1852 = {_e_1859, _e_1856, _e_1853};
    (* src = "src/main.spade:63,23" *)

    \std::default::default[2034]  \default_0 (.output__(_e_1863));
    assign _e_1862 = {_e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863, _e_1863};
    (* src = "src/main.spade:59,20" *)

    \std::array::impl#0::concat[2035]  \concat_0 (.self_i(_e_1852), .other_i(_e_1862), .output__(_e_1851));
    assign _e_1850 = {_e_1851};
    assign output__ = _e_1850;
endmodule


module \ring::impl#49::call[2102]  (
        input[14:0] self_i,
        input[13:0] args_i,
        output[8:0] output__
    );
    `COCOTB_CODE( ring::impl#49::call[2102] )
    logic[14:0] \self ;
    assign \self  = self_i;
    logic[13:0] \args ;
    assign \args  = args_i;
    (* src = "<str>:1,1" *)
    logic[13:0] \entry ;
    (* src = "src/main.spade:128,9" *)
    logic[4:0] \next_head ;
    (* src = "src/main.spade:115,21" *)
    logic[8:0] \wtile ;
    (* src = "src/main.spade:125,9" *)
    logic \write_enable ;
    (* src = "src/main.spade:178,25" *)
    logic[8:0] _e_2002;
    assign \entry  = \args [13:0];
    assign \next_head  = \self [14:10];
    assign \wtile  = \self [9:1];
    assign \write_enable  = \self [0];
    (* src = "src/main.spade:178,25" *)

    \ring::update_slot  \update_slot_0 (.entry_i(\entry ), .address_i(\next_head ), .value_i(\wtile ), .enable_i(\write_enable ), .output__(_e_2002));
    assign output__ = _e_2002;
endmodule


module \core::ops::impl#95::wrapping_add[2037]  (
        input[4:0] self_i,
        input[4:0] rhs_i,
        output[4:0] output__
    );
    `COCOTB_CODE( core::ops::impl#95::wrapping_add[2037] )
    logic[4:0] \self ;
    assign \self  = self_i;
    logic[4:0] \rhs ;
    assign \rhs  = rhs_i;
    (* src = "<compiler dir>/core/ops.spade:212,62" *)
    logic[5:0] _e_2417;
    logic[5:0] \bits ;
    (* src = "<compiler dir>/core/ops.spade:213,34" *)
    logic[4:0] _e_2422;
    logic[4:0] _e_2421;
    assign _e_2417 = \self  + \rhs ;
    assign \bits  = _e_2417;
    assign _e_2422 = \bits [4-:5];
    assign _e_2421 = _e_2422;
    assign output__ = _e_2421;
endmodule


module \core::ops::impl#97::wrapping_sub[2039]  (
        input[4:0] self_i,
        input[4:0] rhs_i,
        output[4:0] output__
    );
    `COCOTB_CODE( core::ops::impl#97::wrapping_sub[2039] )
    logic[4:0] \self ;
    assign \self  = self_i;
    logic[4:0] \rhs ;
    assign \rhs  = rhs_i;
    (* src = "<compiler dir>/core/ops.spade:234,62" *)
    logic[5:0] _e_2439;
    logic[5:0] \bits ;
    (* src = "<compiler dir>/core/ops.spade:235,34" *)
    logic[4:0] _e_2444;
    logic[4:0] _e_2443;
    assign _e_2439 = \self  - \rhs ;
    assign \bits  = _e_2439;
    assign _e_2444 = \bits [4-:5];
    assign _e_2443 = _e_2444;
    assign output__ = _e_2443;
endmodule

`default_nettype none
