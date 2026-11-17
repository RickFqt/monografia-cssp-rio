# Case studies on the CLEARSY Safety Platform with remote I/O

Undergraduate thesis (UFRN/DIMAp) presenting case studies of safety applications developed in B
for the CLEARSY Safety Platform (CSSP), using CSSP-RIO, its remote I/O extension.

## Contents

```
thesis/      the monograph, in LaTeX (abnTeX class)
examples/    B models written for the text of the monograph
```

### `thesis/`

The main file is `thesis/Monografia.tex`; chapters are in `thesis/Capitulos/` and figures in
`thesis/Imagens/`. The ABNT class and style files the document needs are kept next to it, so it
compiles without installing them.

To build it locally, from `thesis/`:

```
latexmk -pdf Monografia.tex
```

On Overleaf, set `thesis/Monografia.tex` as the main document.

`thesis/Monografia.pdf` is versioned so that the current version can be read directly on GitHub.

### `examples/`

```
examples/
├── background/    models illustrating the background chapter (chapter 2)
│   ├── alarm/       the level alarm in plain B
│   └── alarm_rio/   the same alarm as a CSSP project with remote I/O
├── xor_link/      material of the xor_link case study (chapter 4)
└── lift/          material of the lift case study (chapter 4)
```

`examples/xor_link/` and `examples/lift/` hold the I/O maps of each case study, drawn by CSSP-RIO
from its configuration. They show the register of each external input and output, which the
figures of the monograph, grouped by function, leave out. The models themselves are described in
[Case studies](#case-studies).

`examples/background/` holds small models used to illustrate chapter 2. They are not case
studies.

| Folder | Content |
|---|---|
| `alarm/` | A level alarm with hysteresis, an arming switch and a status (disarmed, normal or alarm), in plain B: `alarm_ctx` and `alarm_logic`, each with its implementation. To use it, create an Atelier B project and add the four components. |
| `alarm_rio/` | The same alarm as a CSSP project with remote I/O. `io_config.json` declares one input and one output of each kind: the arming switch (`alarm_enable`) as a local input, the level as an external input, the alarm lamp as a local output and the alarm status (`alarm_status`, disarmed, normal or alarm) as an external output. The four components written by the developer (`user_ctx`, `logic` and their implementations) are given; the others are generated. `io_map.svg` is the I/O map drawn when the project is created. See below. |

To build `alarm_rio`, from a clone of CSSP-RIO, create the project from the configuration, then
replace the four generated components by those of this folder:

```
tools\new_project.cmd --name alarm_rio --io-config <path to examples\background\alarm_rio\io_config.json>
```

## Case studies

CSSP-RIO is publicly available at
<https://github.com/CLEARSY/CSSP-RIO-Early-Access>.

The case studies of chapter 4 (`xor_link`, `lift` and the railway interlocking) are developed as
examples of CSSP-RIO and are not copied here, so that a single version of each model exists. They
are not yet in the public repository. Once published, each one will be under `examples/`, with its
own README and its B project archived as a `.arc` file, and the version of CSSP-RIO that matches
the text of the monograph will be recorded here.
