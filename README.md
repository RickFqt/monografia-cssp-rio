# Case studies on the CLEARSY Safety Platform with remote I/O

Undergraduate thesis (UFRN/DIMAp) presenting case studies of safety applications developed in B
for the CLEARSY Safety Platform (CSSP), using CSSP-RIO, its remote I/O extension.

## Contents

```
thesis/      the monograph, in LaTeX (abnTeX class)
examples/    one folder per example of the monograph, each with its README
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
├── background/      models illustrating the background chapter (chapter 2)
│   ├── alarm/         the level alarm in B (section 2.2)
│   └── alarm_rio/     the same alarm as a CSSP project with remote I/O (section 2.5.1)
├── xor_link/        case study: detecting an altered frame on a remote link (section 4.1)
├── lift/            case study: a lift controller (section 4.2)
└── interlocking/    case study: a railway interlocking (chapter 4)
```

The two examples of `background/` were written for chapter 2, and their B components are kept
here, with the instructions to prove and run them.

The three case studies are examples of CSSP-RIO. Their material (B projects, device programs and
I/O configurations) is kept in the CSSP-RIO repository, so that a single version of each model
exists, and is not copied here. Each folder describes its case study and will link to it once it
is published.

## Case studies

CSSP-RIO is publicly available at
<https://github.com/CLEARSY/CSSP-RIO-Early-Access>.

The case studies are not yet published there. Once they are, the link to each one will be added
to its folder under `examples/`, and the version of CSSP-RIO that matches the text of the
monograph will be recorded here.
