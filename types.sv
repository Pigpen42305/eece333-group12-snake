`ifndef _TYPES_SV_
`define _TYPES_SV_
/*
DOCS:
    This file is a header. It defines the types that
    are shared between module files. To organize the
    types of busses organized and reduce repetition
    and please use the types here, or add new ones.
    The invariants of these types should be honored.
*/

/*
DOCS: The joystick's pins.

SAFETY: These signals are active `HIGH`.

IMPORTANT:
- `TOP` expects active `LOW`.
- Invert and debounce before passing to submodules.
*/
typedef struct packed {
    logic unsigned right;
    logic unsigned up;
    logic unsigned left;
    logic unsigned down;
    logic unsigned center;
} Joystick;

/*
DOCS: The clock and reset for sequential modules.

SAFETY:
- `Seq` is only intended for the `CLK_16MHz` and `nRST`
  signals. Define a type alias if another `clk` or `nrst` is used.
- `nrst` must be active `LOW`!
*/
typedef struct packed {
    // INFO: Clock signal.
    logic unsigned clk;
    // INFO: Active low reset signal.
    logic unsigned nrst;
} Seq;

/*
DOCS: The volume controls.

SAFETY: These signals are active `HIGH`.

IMPORTANT:
- `TOP` expects active `LOW`.
- Invert and debounce before passing to submodules.
*/
typedef struct packed {
    /*
    INFO: Volume selection.

    NOTE: `vol[0]` is the MSB.
    */
    logic unsigned [1:0] vol;
    // INFO: Mute enabled.
    logic unsigned mute;
} Volume;

`endif
