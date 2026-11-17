`ifndef _DISPLAY_DRIVER_ORIGINAL_SV_

// Must have started defining _DISPLAY_DRIVER_SV_!
`_DISPLAY_DRIVER_SV_
// Key macro must be defined!
`_DISPLAY_DRIVER_ORIGINAL_SV_KEY_
`undef _DISPLAY_DRIVER_ORIGINAL_SV_KEY_

`define _DISPLAY_DRIVER_ORIGINAL_SV_

module display_driver_original (
        input  logic clk,
        input  logic nRST,
        input  logic [5:0] color [0:2], // red, green, blue from 0-63 - color of pixel at row, col
        input  logic color_valid,
        input  logic [8:0] start_row, start_col, end_row, end_col, // Region to write, inclusive
        input  logic start_write, // Start write seqeuence
        output logic [8:0] row, col, // Location of next pixel
        output logic ready, // Ready to start a new write
        output logic [7:0] DISPLAY_DB,
        output logic DISPLAY_WRX,
        output logic DISPLAY_DCX,
        output logic DISPLAY_CSX,
        output logic DISPLAY_RESX,
        output logic DISPLAY_BACKLIGHT
    );

    assign DISPLAY_BACKLIGHT = 1;

    typedef struct packed {
        logic unsigned [7:0] data;
        logic unsigned dcx;
    } display_word;

    localparam unsigned CLK_FREQ_MHz = 16;
    localparam unsigned RESET_LOW = 5 * CLK_FREQ_MHz * 1000; // Hold reset low for 5ms
    localparam unsigned STARTUP_DELAY = 120 * CLK_FREQ_MHz * 1000; // Wait for 120ms before sending commands
    localparam unsigned SLPOUT_DELAY = 5 * CLK_FREQ_MHz * 1000; // Wait 5ms after sending SLPOUT before sending other commands
    localparam unsigned DELAY_COUNTER_BITS = $clog2(STARTUP_DELAY + 1);
    localparam display_word STARTUP_WORDS [0:3] = '{
        '{8'h36, 0}, /*MADCTL*/
        '{8'h70, 1}, /*MADCTL param - swap rows and columns, flip x, flip y*/
        '{8'h21, 0}, /*INVON*/
        '{8'h29, 0}  /*DISPON*/
    };
    display_word header_words [0:10];
    assign header_words = '{
        '{8'h2A, 0}, /*CASET*/
        '{{7'd0, start_col[8]}, 1}, /*Start column high order byte*/
        '{start_col[7:0], 1}, /*Start column low order byte*/
        '{{7'd0, end_col[8]}, 1}, /*End column high order byte*/
        '{end_col[7:0], 1}, /*End column low order byte*/
        '{8'h2B, 0}, /*RASET*/
        '{{7'd0, start_row[8]}, 1}, /*Start row high order byte*/
        '{start_row[7:0], 1}, /*Start row low order byte*/
        '{{7'd0, end_row[8]}, 1}, /*End row high order byte*/
        '{end_row[7:0], 1}, /*End row low order byte*/
        '{8'h2C, 0} /*RAMWR*/
    };
    display_word pixel_words [0:2];
    assign pixel_words = '{'{{color[0], 2'b0}, 1}, '{{color[1], 2'b0}, 1}, '{{color[2], 2'b0}, 1}};


    logic unsigned [DELAY_COUNTER_BITS-1:0] delay_counter;
    logic unsigned [4:0] word_counter;

    enum logic unsigned [2:0] {RESET, WAIT_RESET, SLPOUT, WAIT_SLPOUT, WRITE_STARTUP_WORDS, READY, WRITE_HEADER_WORDS, WRITE_PIXEL} state;

    assign DISPLAY_RESX = state != RESET;
    assign DISPLAY_CSX = state == RESET || state == WAIT_RESET;
    assign ready = state == READY;

    logic unsigned row_ending;
    assign row_ending = col == end_col;
    logic unsigned last_row;
    assign last_row = row == end_row;

    // Startup handler
    always_ff @(posedge clk, negedge nRST) begin
        if (!nRST) begin
            state <= RESET;
            delay_counter <= 0;
            word_counter <= 0;
            DISPLAY_DCX <= 0;
            DISPLAY_WRX <= 1;
            DISPLAY_DB <= 0;
            row <= 0;
            col <= 0;
        end else begin
            // Startup handling
            delay_counter <= delay_counter + 1;
            case (state)
                RESET: begin
                    if (delay_counter == RESET_LOW) begin
                        delay_counter <= 0;
                        word_counter <= 0;
                        DISPLAY_DCX <= 0;
                        DISPLAY_WRX <= 1;
                        DISPLAY_DB <= 0;
                        state <= WAIT_RESET;
                    end
                end
                WAIT_RESET: begin
                    if (delay_counter == STARTUP_DELAY) begin
                        state <= SLPOUT;
                    end
                end
                SLPOUT: begin
                    if (DISPLAY_WRX == 1) begin
                        // Prepare data
                        DISPLAY_WRX <= 0;
                        DISPLAY_DCX <= 0;
                        DISPLAY_DB <= 8'h11; // SLPOUT
                    end else begin
                        // Display reads on rising edge of WRX
                        DISPLAY_WRX <= 1;
                        delay_counter <= 0;
                        state <= WAIT_SLPOUT;
                    end
                end
                WAIT_SLPOUT: begin
                    if (delay_counter == SLPOUT_DELAY) begin
                        state <= WRITE_STARTUP_WORDS;
                        word_counter <= 0;
                    end
                end
                WRITE_STARTUP_WORDS: begin
                    if (DISPLAY_WRX == 1) begin
                        DISPLAY_WRX <= 0;
                        DISPLAY_DB <= STARTUP_WORDS[word_counter].data;
                        DISPLAY_DCX <= STARTUP_WORDS[word_counter].dcx;
                    end else begin
                        DISPLAY_WRX <= 1;
                        word_counter <= word_counter + 1;
                        if ($signed(word_counter) == $size(STARTUP_WORDS) - 1) begin
                            state <= READY;
                        end
                    end
                end
                READY: begin
                    if (start_write) begin
                        word_counter <= 0;
                        state <= WRITE_HEADER_WORDS;
                        row <= start_row;
                        col <= start_col;
                    end
                end
                WRITE_HEADER_WORDS: begin
                    if (DISPLAY_WRX == 1) begin
                        DISPLAY_WRX <= 0;
                        DISPLAY_DB <= header_words[word_counter].data;
                        DISPLAY_DCX <= header_words[word_counter].dcx;
                    end else begin
                        DISPLAY_WRX <= 1;
                        word_counter <= word_counter + 1;
                        if ($signed(word_counter) == $size(header_words) - 1) begin
                            state <= WRITE_PIXEL;
                            word_counter <= 0;
                        end
                    end
                end
                WRITE_PIXEL: begin
                    if (DISPLAY_WRX == 1) begin
                        if (color_valid) begin
                            DISPLAY_WRX <= 0;
                            DISPLAY_DB <= pixel_words[word_counter].data;
                            DISPLAY_DCX <= pixel_words[word_counter].dcx;
                        end
                    end else begin
                        DISPLAY_WRX <= 1;
                        word_counter <= word_counter + 1;
                        if ($signed(word_counter) == $size(pixel_words) - 1) begin
                            // End of pixel - advance to next pixel, or finish
                            col <= row_ending ? start_col : col + 1;
                            row <= row_ending ? row + 1 : row;
                            word_counter <= 0;
                            if (row_ending && last_row) begin
                                state <= READY;
                            end
                        end
                    end
                end
                default: begin
                    if (delay_counter == RESET_LOW) begin
                        delay_counter <= 0;
                        word_counter <= 0;
                        DISPLAY_DCX <= 0;
                        DISPLAY_WRX <= 1;
                        DISPLAY_DB <= 0;
                        state <= WAIT_RESET;
                    end
                end
            endcase
        end
    end

endmodule

`endif
