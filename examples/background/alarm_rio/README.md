# `alarm_rio`: the level alarm with remote I/O

Example of section 2.5.1 of the monograph. It is the alarm of [`../alarm`](../alarm) built as a
project of the CLEARSY Safety Platform, using CSSP-RIO, its remote I/O extension.

The switch and the lamp are digital, and become a local input and a local output of the board.
The level, an integer, and the status, one of three codes, do not fit the inputs and outputs of
the board, and become an external input and an external output.

| Name | Direction | Kind | |
|---|---|---|---|
| `alarm_enable` | input | local | input I1 of the simulator |
| `level` | input | external | register 0 |
| `alarm_lamp` | output | local | output O1 of the simulator |
| `alarm_status` | output | external | register 64 |

## Files

| File | Content |
|---|---|
| `io_config.json` | The configuration of the project, from which it is generated. |
| `user_ctx.mch`, `user_ctx_i.imp` | The constants (the two thresholds and the three codes of the status) and their values. |
| `logic.mch`, `logic_i.imp` | The specification and the implementation of `user_logic`, the operation executed on every cycle. |
| `io_map.svg` | The I/O map drawn by CSSP-RIO when the project is created. |

Only the four components written by the developer are given. The others are generated with the
project.

## Building and running it

From a clone of CSSP-RIO, with `CSSP_INSTALL_ROOT` set as described in its documentation:

1. Create the project from the configuration:

   ```
   tools\new_project.cmd --name alarm_rio --io-config <path to this folder>\io_config.json
   ```

2. Replace the four generated components `user_ctx`, `user_ctx_i`, `logic` and `logic_i` by
   those of this folder.
3. Open the project in Atelier B, prove it (all 99 proof obligations are proved), and build it
   once, so that the simulator library exists.
4. Start, each in its own console and in this order, the network adapter, the simulator and the
   operator panel:

   ```
   scripts\run_adapter.cmd alarm_rio
   scripts\emu_with_remote.cmd alarm_rio
   python devices\operator_panel.py --project alarm_rio
   ```

5. In the operator panel, claim `level` and send a value. Switch I1 on in the simulator: above
   800, the lamp O1 lights and `alarm_status` becomes 2; below 750, the lamp goes off and the
   status becomes 1. With I1 off, the status is 0.
