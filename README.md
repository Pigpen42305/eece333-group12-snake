# EECE333 Fall 2026 Project

Important files:

1. `top.sv`
    - Type: **Top**
    - Features:
      - `TOP`:
        - Kind: `module`
        - Type: **Top**
2. `types.sv`:
    - Type: *Header*
    - Features:
      - `Joystick`:
        - Kind: `typedef`
        - Type: `struct packed`
        - Wraps the `DIRSW` in a structure that
          represents the joystick and its switches.
      - `Seq`:
        - Kind: `typedef`
        - Type: `struct packed`
        - Bundles the `CLK_16MHz` and `nRST` signals.
        - Intended for any sequential module.
      - `Volume`:
        - Kind: `typedef`
        - Type: `struct packed`
        - Bundles the volume controls.
