# `alarm`: a level alarm in B

Example of section 2.2 of the monograph, used to present the B method.

A level is read periodically. When a switch is on, the alarm is raised above a threshold `HIGH`,
and cleared below a lower threshold `LOW`, keeping its state in between (hysteresis). When the
switch is off, the alarm is not raised. A status reports whether the alarm is disarmed, normal or
in alarm.

## Components

| File | Content |
|---|---|
| `alarm_ctx.mch` | The constants: the maximum level, the two thresholds and the three codes of the status. |
| `alarm_ctx_i.imp` | Their values. |
| `alarm_logic.mch` | The specification: the state, the invariant with the safety property, and the operations `sample`, `get_alarm` and `get_status`. |
| `alarm_logic_i.imp` | The implementation, with the local operation `hysteresis`. |

## Using it

Create an Atelier B project, add the four components, and run type checking, proof obligation
generation and the automatic prover. All 20 proof obligations are proved.
