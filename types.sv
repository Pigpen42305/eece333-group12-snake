`ifndef _TYPES_SV_
`define _TYPES_SV_

// The joystick's pins.
typedef struct packed {
    logic right;
    logic up;
    logic left;
    logic down;
    logic center;
} Joystick;

// The clock and reset.
typedef struct packed {
    // Clock.
    logic clk;
    // Active low reset.
    logic nrst;
} Sync;

// The volume control switches.
typedef struct packed {
    logic [1:0] vol;
    logic mute;
} Volume;

`endif
