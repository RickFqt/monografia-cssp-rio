# `xor_link`: detecting an altered frame on a remote link

Case study of section 4.1 of the monograph.

A sender outside the platform transmits a 32-bit measurement as two 16-bit words, each with a
guard computed by exclusive-or with a key known to both ends of the link. The safety function,
specified and proved in B, only publishes the measurement when both words satisfy the guard
relation, and counts the frames it rejects. The example shows a safety function that verifies
its own inputs, and where that verification stops: an alteration applied to a word and to its
guard at the same position goes unnoticed.

## Where to find it

The case study is an example of CSSP-RIO, and its material (B project, device programs and I/O
configuration) is kept in the CSSP-RIO repository, so that a single version of the model exists:

<https://github.com/CLEARSY/CSSP-RIO-Early-Access>

It is not published there yet. The link to the example itself will be added here once it is.

## In this folder

| File | Content |
|---|---|
| `io-map.png` | The I/O map of the project, drawn by CSSP-RIO from its configuration. It shows the register of each external input and output, which the figure of the monograph, grouped by function, leaves out. |
