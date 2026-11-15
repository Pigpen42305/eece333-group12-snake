`include "types.sv"

import display_driver_types::*;

import Color::Color;

/*
    DOCS: Display Driver

    NOTE(ports, inputs):
    - `Seq seq`
    - `Color color`
    - `logic color_valid`
    - `Region region`
    - `logic start_write`

    NOTE(ports, outputs):
    - `Position location`
    - `logic ready`
    - `DisplayInterface display`
*/
module display_driver (
        input Seq seq,
        input Color color, // red, green, blue from 0-63 - color of pixel at row, col
        input logic color_valid,
        input Region region, // Region to write, inclusive
        input logic start_write, // Start write seqeuence
        output Position location, // Location of next pixel
        output logic ready, // Ready to start a new write
        output DisplayInterface display
    );

    assign display.backlight = 1;

    typedef struct packed {
        logic [7:0] data;
        logic dcx;
    } DisplayWord;

    localparam CLK_FREQ_MHz = 16;
    localparam unsigned RESET_LOW = 5 * CLK_FREQ_MHz * 1000; // Hold reset low for 5ms
    localparam unsigned STARTUP_DELAY = 120 * CLK_FREQ_MHz * 1000; // Wait for 120ms before sending commands
    localparam unsigned SLPOUT_DELAY = 5 * CLK_FREQ_MHz * 1000; // Wait 5ms after sending SLPOUT before sending other commands
    localparam DELAY_COUNTER_BITS = $clog2(STARTUP_DELAY + 1);
    localparam DisplayWord STARTUP_WORDS [0:3] = '{
        '{8'h36, 0}, /*MADCTL*/
        '{8'h70, 1}, /*MADCTL param - swap rows and columns, flip x, flip y*/
        '{8'h21, 0}, /*INVON*/
        '{8'h29, 0}  /*DISPON*/
    };
    DisplayWord header_words [0:10];
    assign header_words = '{
        '{8'h2A, 0}, /*CASET*/
        '{{7'd0, region.start.col[8]}, 1}, /*Start column high order byte*/
        '{region.start.col[7:0], 1}, /*Start column low order byte*/
        '{{7'd0, region.end_.col[8]}, 1}, /*End column high order byte*/
        '{region.end_.col[7:0], 1}, /*End column low order byte*/
        '{8'h2B, 0}, /*RASET*/
        '{{7'd0, region.start.row[8]}, 1}, /*Start row high order byte*/
        '{region.start.row[7:0], 1}, /*Start row low order byte*/
        '{{7'd0, region.end_.row[8]}, 1}, /*End row high order byte*/
        '{region.end_.row[7:0], 1}, /*End row low order byte*/
        '{8'h2C, 0} /*RAMWR*/
    };
    DisplayWord pixel_words [0:2];
    assign pixel_words = '{
        '{
            {color.rgb.red, 2'b0}, 1
        },
        '{
            {color.rgb.green, 2'b0}, 1
        },
        '{
            {color.rgb.blue, 2'b0}, 1
        }
    };


    logic unsigned [DELAY_COUNTER_BITS-1:0] delay_counter;
    logic unsigned [4:0] word_counter;

    enum logic unsigned [2:0] {RESET, WAIT_RESET, SLPOUT, WAIT_SLPOUT, WRITE_STARTUP_WORDS, READY, WRITE_HEADER_WORDS, WRITE_PIXEL} state;

    assign display.resx = state != RESET;
    assign display.csx = state == RESET || state == WAIT_RESET;
    assign ready = state == READY;

    logic unsigned row_ending;
    assign row_ending = location.col == region.end_.col;
    logic unsigned last_row;
    assign last_row = location.row == region.end_.row;

    // Startup handler
    always_ff @(posedge seq.clk, negedge seq.nrst) begin
        if (!seq.nrst) begin
            state <= RESET;
            delay_counter <= 0;
            word_counter <= 0;
            display.dcx <= 0;
            display.wrx <= 1;
            display.data_bus <= 0;
            location <= '{ row: 0, col: 0 };
        end else begin
            // Startup handling
            delay_counter <= delay_counter + 1;
            case (state)
                RESET: begin
                    if (delay_counter == RESET_LOW) begin
                        delay_counter <= 0;
                        word_counter <= 0;
                        display.dcx <= 0;
                        display.wrx <= 1;
                        display.data_bus <= 0;
                        state <= WAIT_RESET;
                    end
                end
                WAIT_RESET: begin
                    if (delay_counter == STARTUP_DELAY) begin
                        state <= SLPOUT;
                    end
                end
                SLPOUT: begin
                    if (display.wrx == 1) begin
                        // Prepare data
                        display.wrx <= 0;
                        display.dcx <= 0;
                        display.data_bus <= 8'h11; // SLPOUT
                    end else begin
                        // Display reads on rising edge of WRX
                        display.wrx <= 1;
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
                    if (display.wrx == 1) begin
                        display.wrx <= 0;
                        display.data_bus <= STARTUP_WORDS[word_counter].data;
                        display.dcx <= STARTUP_WORDS[word_counter].dcx;
                    end else begin
                        display.wrx <= 1;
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
                        location <= region.start;
                    end
                end
                WRITE_HEADER_WORDS: begin
                    if (display.wrx == 1) begin
                        display.wrx <= 0;
                        display.data_bus <= header_words[word_counter].data;
                        display.dcx <= header_words[word_counter].dcx;
                    end else begin
                        display.wrx <= 1;
                        word_counter <= word_counter + 1;
                        if ($signed(word_counter) == $size(header_words) - 1) begin
                            state <= WRITE_PIXEL;
                            word_counter <= 0;
                        end
                    end
                end
                WRITE_PIXEL: begin
                    if (display.wrx == 1) begin
                        if (color_valid) begin
                            display.wrx <= 0;
                            display.data_bus <= pixel_words[word_counter].data;
                            display.dcx <= pixel_words[word_counter].dcx;
                        end
                    end else begin
                        display.wrx <= 1;
                        word_counter <= word_counter + 1;
                        if ($signed(word_counter) == $size(pixel_words) - 1) begin
                            // End of pixel - advance to next pixel, or finish
                            location.col <= row_ending ? region.start.col : location.col + 1;
                            location.row <= row_ending ? location.row + 1 : location.row;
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
                        display.dcx <= 0;
                        display.wrx <= 1;
                        display.data_bus <= 0;
                        state <= WAIT_RESET;
                    end
                end
            endcase
        end
    end

endmodule
