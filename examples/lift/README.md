# `lift`: a lift controller

Case study of section 4.2 of the monograph.

An eleven-floor lift whose controller is specified and proved in B. The controller serves the
cabin and landing calls, opens and closes the door, and stops the lift on faults of the plant, a
jammed door or a jammed motor. Its safety properties, such as never moving with the door open,
are stated in the invariant and proved.

The case study comes in two variants, which share the same controller and differ in the way the
buttons and the lamps reach the model:

- in variant A, every button and lamp has its own external input or output;
- in variant B, buttons and lamps are packed into 16-bit words, each bit sent together with its
  complement, and the controller enters a degraded mode when the link fails for too long.

## Where to find it

The case study is an example of CSSP-RIO, and its material (the B projects of both variants,
the device programs and the I/O configurations) is kept in the CSSP-RIO repository, so that a
single version of the model exists:

<https://github.com/CLEARSY/CSSP-RIO-Early-Access>

It is not published there yet. The link to the example itself will be added here once it is.

## In this folder

| File | Content |
|---|---|
| `io-map-variant-a.png` | The I/O map of variant A, drawn by CSSP-RIO from its configuration. |
| `io-map-variant-b.png` | The I/O map of variant B, drawn by CSSP-RIO from its configuration. |

The maps show the register of each external input and output, which the figures of the
monograph, grouped by function, leave out.
