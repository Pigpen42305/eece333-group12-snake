# Snake on FPGA

Contributors:
- Michael Pittman
- Keian Anthony
- ChatGPT (See #Contributions)

## Overview

We have implemented Snake on an FPGA.

Snake is a game where the player controls a snake that eats apples. When the snake's head reaches an apple, the apple is consumed, placed in a random open space, and the snake grows. The player scores each time they guide the snake to eat an apple, and the player wins after reaching a certain score. The player loses if the snake attempts to move off-screen or into itself.

In our implementation:
- The player scores 1 point per apple.
- The snake starts with a length of 3 (2 body segments and the head)
- When playing, the snake steps every 150 ms
  - If the snake's head would step off-screen, then the player loses.
  - If the snake's head would step onto the snake's body, then the player loses.
  - If the snake's head steps onto an apple, the snake grows, the player scores, and the apple is relocated.
    - If the player's score is greater than or equal to the target score, then the player wins.
- There are sounds for wins and losses which depends on the current state of the FSM.
- Sound can be adjusted by switches 0, 1, and 2:
  - Switches 0 and 1 are the volume:
    - ```systemverilog
      case (~{SW[0], SW[1]})
          2'b00: /* Maximum volume    */ ;
          2'b01: /* Reduced volume    */ ;
          2'b10: /* Even lower volume */ ;
          2'b11: /* Lowest volume     */ ;
      endcase
      ```
  - If switch 2 is on, all audio is muted.
- The snake's speed can be adjusted by switches 3 and 4:
  - ```systemverilog
    case (~{SW[3], SW[4]})
        2'b00: /* 1 speed   (150.0 ms) */ ;
        2'b01: /* 4/3 speed (112.5 ms) */ ;
        2'b10: /* 2 speed   ( 75.0 ms) */ ;
        2'b11: /* 4 speed   ( 37.5 ms) */ ;
    endcase
    ```
  - Changes to these switches are reflected immediately.
- The winning score can be reduced using switch 5 (baby mode):
  - When off: The winning score is 20.
  - When on: The winning score is 10.
  - During the game:
    - Winning can only happen when an apple is eaten.
    - If baby mode is enabled mid-game, and the score is >= 10, then the earliest the player can win is when eating the next apple.
- The player controls the snake using the joystick.
  - The snake holds it's heading.
  - The snake may turn left, right, or forward (relative to it's current heading).
  - There is defensive programing to protect the player from moving backwards into their own body.
  - The center input is used to start the game, or restart the game from a win or loss.
  - SLIGHT BUG: The player can set the initial heading of the snake from the start screen (up, right (default), or down).
- The apple is always relocated to a valid and open space:
  - Valid, meaning on-screen.
  - Open, meaning not occupied by the snake's head or body segments.

## Block Diagram

This block diagram was used for debugging and feature planning. It includes both `module`s and `struct`s within the `TOP` module.

![diagram](./Block_Diagram.png)

## State Machine

![state machine](./FSM.jpg)

## Design Description

Unlike the labs that preceeded this project, this project makes extensive use of SystemVerilog's type system (as limited as it is).

This project makes use of the Spade hardware description language, and Verilog, in addition to SystemVerilog.

Additionally, Lattice Diamond failed to properly resolve include order. This project manually includes all files, which helps document dependencies.

### top.sv

- Implements the `TOP` module.
- Defines nets for every core module.
  - Each module has an associated net structure.
  - When instantiating a module, it connects to it's associated net structure.
    - Sequential modules also connect to a shared `Seq` net.
  - Wiring is done between the net structures, and other nets are kept to a minimum.
- The block diagram is derived from the `TOP` module.

### step_timer.sv

- Main structure taken from Lab 2 (7 seg lab).
- Implements the `step_timer` module.
- Associated with the `step_timer_ports` net structure.
- Drives the FSM's step input, which drives the snake.

### lfsr.sv

- Main logic and what bits to XOR acquired from [LFSR wikipedia page](https://en.wikipedia.org/wiki/Linear-feedback_shift_register) (uses Fibonacci LFSR).
- Implements the `lfsr` module.
- Associated with the `lfsr_ports` net structure.
- Drives the FSM's `rand_bits` input, which drives the apple placement.

### tile_ram.sv

- Implements the `tile_ram` module, and it's associated `tile_ram_p` package.
- Associated with the `tile_ram_ports` net structure.
- Holds the game state.
- Allows reading and writing for the FSM.
- Allows reading for the renderer and display driver.

### ring_buffer.sv

- Wraps the `\ring::ring_buffer` Verilog module.
- Implements it's associated `ring_buffer_p` package.
- Associated with the `ring_buffer_ports` net structure.
- Also uses the `ring_seq` net structure, which allows the FSM to reset the ring buffer.
- Drives the snake's body, as directed by the FSM.

#### spade-ring_buffer.sv

- Implements the `\ring::ring_buffer` Verilog module.
- This file is the Spade compiler's output.
- The Spade source is in `ring_buffer.spade`.

### ring_buffer.spade

- This is the source file for `spade-ring_buffer.sv`.
- Implements the `ring_buffer`'s internal logic.

### snake_fsm_wrapper.sv

- Wraps the `snake_fsm` module.
- Implements it's associated `snake_fsm_wrapper_p` package.
- Associated with the `snake_fsm_ports` net structure.
- This module is the core of the project.
- This wrapper adds type definitions for the `snake_fsm` module.

#### snake_fsm.sv

- Implements the core logic of the snake game.
- You can view the changes and iterations [here](https://github.com/Pigpen42305/eece333-group12-snake/blame/main/snake_fsm.sv).
- Initial structure taken from lab 3 (traffic fsm lab).

### audio_driver.sv

- Implements the `audio_driver` module, and it's associated `audio_driver_p` package.
- Associated with the `audio_driver_ports` net structure and the top-level `I2C_SDA` net.
- Integrated by Michael Pittman with the help of ChatGPT.
- Drives the game's win and lose sounds.

### message_rom.sv

- Structure taken from lab 5 (LCD graphics lab).
- Implements the `message_rom` module.
- Associated with the `message_rom_ports` net structure.
- Drives the game's win and lose screens.

### score_display.sv

- Structure taken from lab 2 (7 seg lab).
- Implements the `score_display` module.
- Associated with the `score_display_ports` net structure.
- Drives the 7-segment displays.

### tile_renderer.sv

- Implements the `tile_renderer` module, and it's associated `tile_renderer_p` package.
- Associated with the `tile_renderer_ports` net structure.
- Drives and is driven by the display driver

### display_driver.sv

- Wraps the `display_driver_original.sv` file.
- Implements it's associated `display_driver_p` package.
- Associated with the `display_driver_ports` net structure.
- This wrapper adds type definitions for the `display_driver_original` module.
- Drives and is driven by the tile renderer.
- Drives the display.

#### display_driver_original.sv

- Wrapped by the `display_driver.sv` file.
- Adapted from lab 5.

### types.sv

- Included by most of the project's files.
- Defines functions and types that are shared across multiple files.

## Verification

We did not write testbenches to simulate and verify our project's modules.

Instead, we followed a very different approach:

### Static Analysis

#### IDE

Michael used the Zed code editor.

The Verilog Extension (ID: `verilog`) was used with the following settings:

```json
{
  "languages": {
    "SystemVerilog": {
      "enable_language_server": true,
      "language_servers": [
        "slang-server",
        "!svls",
        "!veridian",
        "..."
      ]
    }
  }
}
```

These settings enable the `slang` language server, which checks for errors and warnings like:
- Syntax errors.
- Implicit conversions.
- Truncation.
- Missing explicit conversions.
- Unused nets.
- Undriven nets.
- Assigned but unused nets.
- Missing `default` cases.
- Unhandled `enum` variants.
- Comparisons of signed values with unsigned values.
- Implicit nets.
- Operations between values of different types.
- Other warnings: <https://sv-lang.com/warning-ref.html>

**For every file we write, we push for *ZERO* warnings and errors!**

We do this to guarantee that the written code does what we expect, and is fully defined. The synthesized result should be obvious upon reading the code, and we leave no room for the synthesizer to imply behavior.

#### Layout Tracking

We maintained the block diagram for every commit to the repository that changed the wiring within `TOP`.

Every net structure is tracked manually, to make sure every net is both driving something (at least one thing) and being driven (by exactly one driver).

By keeping an accurate diagram with every net structure field, we can verify that the expectations between any 2 modules is always aligned, and completely specified.

#### Type System Leverage

In the `TOP` module, all module connect to an associated net structure. Connections between modules are actually defined through `assign` statements, which connect the nets between net structures. This makes the connections easier to trace for the block diagram and debugging.

In some cases, entire net structures can be connected when there are tightly coupled interfaces. This reduces the opportunities to forget a specific field.

#### AI Reviews

While fallible, AI chatbots like Claude and ChatGPT do a good job of looking for potential errors in the source code. Around 20% of issues flagged by AI were not issues, but the remaining 80% were either in-progress or genuine correctness issues, which allowed us to fix issues as they were written, rather than at the end.

## Resource Use

## What We Learned

### Michael Pittman

### Keian Anthony
This project was very complex with the challenges we set for ourselves. Working with Michael has challenged my understanding of what is possible with a hardware descriptive language like SystemVerilog. Throughout this project, we used a plethora of new syntax and verbage to write codeblocks and rewrite previously written code. For example, in lab 2 (7 segment display lab), we learned one method of doing a lookup table was a simple enum lookup which corresponded to 8 bits that turned on or off segments based on what value you were trying to light up. However, in our final project, we rewrote this module to separate the enum values to be clustered in a 'types.sv' file with other enums and other used variables. This helped with organization of the project, but added a layer of complexity with wiring and syntax.

The hardest bug I had was a timing issue with the apple logic in the fsm. I kept trying to read a tile from our tile_map, and do combinational logic with an apple tile to do a validation check to make sure I could place it in that spot (all in the same clock cycle). I had help from AI finding this bug once the logic wasn't working as I intended. One way I could have done this would have been to write a testbench for every function in the fsm, but due to time limitations this simply wasn't feasible. This was fixed by making an intermediate state between reading the tile and combinational logic for tile validation. This allowed the logic to happen over 2 clock cycles instead of 1 and fixed the timing issue.

## Contributions

### Michael's Contributions

### Keian's Contributions

- binary_to_7seg.sv (first draft)
- lfsr.sv
- message_rom.sv
- score_display.sv
- snake_fsm.sv
- step_timer.sv

### ChatGPT's contributions

- Error checking while writing files to protect us from synthesis errors.
  - Very useful for locating potential timing issues when writing the FSM so I (Keian) could write additional required states to circumvent these issues. One such bug is described in the 'what I learned' section.

## Source Code
