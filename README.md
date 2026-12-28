# tuwien-assignment-template

![GitHub Release Badge](https://img.shields.io/github/v/release/Smonman/tuwien-assignment-template)
![Overleaf Badge](https://img.shields.io/badge/Overleaf-046530)
![Visual Studio Code Badge](https://img.shields.io/badge/Visual%20Studio%20Code-0078d4)
![Latexmk Badge](https://img.shields.io/badge/Latexmk-gray)
![just Badge](https://img.shields.io/badge/just-1d1f21)

_*This template aims to streamline the writing of digital assignments.*_

![banner](./docs/banner.png)

An in-official Latex template for TU Wien assignments.
Take a look at the [example](./example.pdf)!

## Why should I use this template?

Writing assignments isn't necessarily a joyful activity. Out of a need to reduce workload this template was written. Its purpose is not to be an efficient lightweight template but rather a fully loaded, plug-and-play, out of the box template. It provides additional commands to help specifically with assignments. The idea was that one can start working using this template, without worrying about packages to import or settings to change.

## How do I use this template?

### Overleaf

Download the latest version of this template from the [release page](https://github.com/Smonman/tuwien-assignment-template/releases). Then on [Overleaf](https://www.overleaf.com/project) click "New Project" > "Upload Project" and select the downloaded ZIP archive.

### Visual Studio Code with TeXStudio

You can simly download this template from the [release page](https://github.com/Smonman/tuwien-assignment-template/releases), and open the whole folder after extracting in VS Code.

## What can this template do?

This template comes with a sleek design that is kept closely to the original Latex article style. It also provides environments for exercises and solutions. Which are conveniently numbered.

This template loads a bunch of other packages:

| Package            | Reason | Link |
| ---                | ---    | --- |
| `ifdraft`          | conditional statements based on the `draft` flag | <https://ctan.org/pkg/ifdraft> |
| `geometry`         | page layout | <https://ctan.org/pkg/geometry> |
| `scrlayer-scrpage` | interface for defining page styles for KOMA-script documents | <https://ctan.org/pkg/scrlayer-scrpage> |
| `lmodern`          | use _Latin Modern_ font, which is a version of the default _Computer Modern_ font, that is optimized for PDFs | <https://ctan.org/pkg/lmodern> |
| `inputenc`         | input encoding | <https://ctan.org/pkg/inputenc> |
| `fontenc`          | font encoding | <https://ctan.org/pkg/fontenc> |
| `babel`            | language | <https://ctan.org/pkg/babel> |
| `csquotes`         | automatic quoting based on language | <https://ctan.org/pkg/csquotes> |
| `iflang`           | conditional statements based on selected language | <https://ctan.org/pkg/iflang> |
| `ifthen`           | generic conditional statements | <https://ctan.org/pkg/ifthen> |
| `amsfonts`         | math font | <https://ctan.org/pkg/amsfonts> |
| `amsmath`          | extensive math typesetting | <https://ctan.org/pkg/amsmath> |
| `amssymb`          | more math symbols | |
| `mathtools`        | more math typesetting macros for beautiful math | <https://ctan.org/pkg/mathtools> |
| `amsthm`           | create math theorems | <https://ctan.org/pkg/amsthm> |
| `cancel`           | to show terms cancelling out in equations | <https://ctan.org/pkg/cancel> |
| `siunitx`          | units and large number handling | <https://ctan.org/pkg/siunitx> |
| `microtype`        | improves the spacing between words and letters | <https://ctan.org/pkg/microtype> |
| `enumitem`         | provides more flexibility for enumerations, especially horizontal lists | <https://ctan.org/pkg/enumitem> |
| `graphicx`         | graphics (images) | <https://ctan.org/pkg/graphicx> |
| `array`            | extension of array and tabular environments | <https://ctan.org/pkg/array> |
| `xcolor`           | colors | <https://ctan.org/pkg/xcolor> |
| `fp`               | fixed point arithmetic | <https://ctan.org/pkg/fp> |
| `booktabs`         | better table design | <https://ctan.org/pkg/booktabs> |
| `tabularx`         | better table layout | <https://ctan.org/pkg/tabularx> |
| `xltabular`        | `tabularx`-like tables over multiple pages | <https://ctan.org/pkg/xltabular> |
| `nicematrix`       | better matrices | <https://ctan.org/pkg/nicematrix> |
| `multirow`         | allow multi-row cells | <https://ctan.org/pkg/multirow> |
| `makecell`         | table cell configuration | <https://ctan.org/pkg/makecell> |
| `listings`         | code listings | <https://ctan.org/pkg/listings> |
| `pgfkeys`          | PGF keys for custom commands with key-value arguments | <https://ctan.org/pkg/pgfkeys> |
| `tikz`             | TikZ to draw diagrams | <https://ctan.org/pkg/tikz> |
| `varwidth`         | variable width mini-page | <https://ctan.org/pkg/varwidth> |
| `float`            | better control over floating objects | <https://ctan.org/pkg/float> |
| `subcaption`       | for sub-figures | <https://ctan.org/pkg/subcaption> |
| `chngcntr`         | better counter macros | <https://ctan.org/pkg/chngcntr> |
| `tcolorbox`        | text boxes | <https://ctan.org/pkg/tcolorbox> |
| `placeins`         | provides `\FloatBarrier` | <https://ctan.org/pkg/placeins> |
| `hyperref`         | for links and references | <https://ctan.org/pkg/hyperref> |
| `hyperxmp`         | to modify PDF metadata (together with `hyperref`) | <https://ctan.org/pkg/hyperxmp> |
| `glossaries`       | to produce glossaries | <https://ctan.org/pkg/glossaries> |
| `glossaries-extra` | more glossaries macros, used in conjunction with `glossaries` | <https://ctan.org/pkg/glossaries-extra> |

### Exercises and Solutions

The `exercise` is an environment for the exercises that include solutions.
Exercises are numbered within a `section`.
The idea is, that each section represents a singe exercise sheet.
Inside this `exercise` environment multiple `solution` environments can be declared.
These are numbered within the parent exercise environment.

If you don't want to number the exercises according to the section, just use this macro:

```tex
\counterwithout{exercisecounter}{section}
```

There are also minute possibilities to customize these environments. Each `exercise` environment has the following keys:

- `title` the title of the exercise (default "Exercise")
- `subtitle` the subtitle of the exercise (default empty)
- `points` the points of the exercise
- `points/show` a boolean flag to indicate whether to show the points (default false)
- `solution/title` the title for the solution declared within the exercise (default "Solution")

#### Customization

If a specific solution counter should be set to a specific value, this can be done via the

```tex
\setcounter{solutioncounter}{x}
```

macro, where `x` is the new starting number for the counter.

> [!NOTE]
> that the following solutions will also be affected.

If the numbering style of the solutions within an `exercise` environment should be changed, this currently cannot be done via keys, but has to be done _manually_ via the command:

```tex
\renewcommand{\thesolutioncounter}{(\roman{solutioncounter})}
```

at the top inside the corresponding `exercise` environment. In this case, the enumeration will be lowercase roman numerals in braces.

### Math

The packages `amsmath`, `amssymb`, `mathtools` and `amsthm` are already supplied via the template.
Writing proofs and theorems can be done easily via the environments provided by the `amsthm` package.
Take a look at [this guide](https://de.overleaf.com/learn/latex/Theorems_and_proofs) for more details.

Moreover, some math-related commands are changed or added:

| Command        | Starred? | Description                            |
| ---            | ---      | ---                                    |
| `\ceil{}`      | yes      |                                        |
| `\floor{}`     | yes      |                                        |
| `\abs{}`       | yes      |                                        |
| `\norm{}`      | yes      |                                        |
| `\mset{}`      | yes      | creates a simple set                   |
| `\msetmid{}{}` | yes      | creates a simple set with a mid symbol |
| `\mtuple{}`    | yes      | creates a simple tuple                 |
| `\appliesto`   | no       | creates a comma with spacing           |
| `\definedas`   | no       | creates a colon with an equal sign     |
| `\ltrue`       | no       | alias for verum                        |
| `\lfalse`      | no       | alias for falsum                       |
| `\lxor`        | no       | alias for `otimes`                     |
| `\intervaloo`  | no       | interval (open, open)                  |
| `\intervaloc`  | no       | interval (open, closed)                |
| `\intervalco`  | no       | interval (closed, open)                |
| `\intervalcc`  | no       | interval (closed, closed)              |

| Environment  | Description                                                       |
| ---          | ---                                                               |
| `conditions` | is an environment to list mathematical conditions or explanations |

For more details regarding Latex in general take a look at [this cheat sheet](https://de.overleaf.com/latex/templates/a-quick-guide-to-latex/fghqpfgnxggz).

### Language

The package `babel` is used for language support. With the standard being English.
Additionally, the package `csquotes` is imported, for correct quotes based on the primary language selected via `babel`.

You can change the language associated with the document by changing this line right after the beginning of the document:

```tex
\selectlanguage{english}
```

The possible arguments for this are `english` and `naustrian`.

### Graphics

The standard `graphicspath` is set to `./img/`. This can be changed with the

```tex
\graphicspath{{<path>}}
```

command.

### Header

The author, Matrikel-Number, date, title and subtitle are optional, and default to an empty string.

## Develop

This project contains a `justfile` that compiles useful commands when developing. To use it, you have to have [`just`](https://just.systems/man/en/introduction.html) installed on your system.

Furthermore, development requires the following installed tools:

- [`Latexmk`](https://miktex.org/packages/latexmk)
- [`makeglossaries`](https://miktex.org/packages/glossaries)
- [`latexindent`](https://miktex.org/packages/latexindent)

Which are all available through [`MikTeX`](https://miktex.org/). I would recommend using `MikTeX` as it is probably the most comfortable choice to develop LaTeX locally.

### Useful commands

You can see all `just` targets by simply calling

```powershell
just
```

You can format and build either the main file or the example by calling

```powershell
just fmt
just build

just fmt example
just build example
```

respectively.

To produce a new release, use:

```powershell
just release <version>
```

Make sure to update the metadata in the first lines of `tuwienassignment.sty`.

## Changelog

### 0.12.1

- added new `\enablefencedsection` command that can be used with the document class `article` or `scrartcl`. It prepends a `\FloatBarrier` before each `section`
- added new `.latexmkrc` file that includes a call to `makeglossaries`
- set default abbreviation style to `short-nolong`
- set default abbreviation style for acronyms to `long-short`

### 0.12.0

- changed how the margins are computed. This is done so this template can be used with KOMA classes that do not use typearea but DIV.
- added `ifdraft` package
- added `hyperxmp` package for XMP metadata
- the PDF metadata for author and title are now set whenever `\maketitle` is used
- the PDF metadata `final` is now only set if the `draft` option is not given on the document class
- of the `draft` option is given, document frames are shown

### 0.11.0

- remove `parskip` package
- remove `titling` package
- remove `fancyhdr` package
- the template now expects a document class from the KOMAscript universe
- the Matrikel-Number now has to be supplied inside the author field
- the `geometry` package is no longer supplied with the `a4paper` key
- the margins have been changed to 2 cm horizontal and 3 cm vertical
- migrate all commands to use the newer `\NewDocumentCommand` functionality
- migrate all environments to use the newer `\NewDocumentEnvironment` functionality
- add `\intervaloo`, `\intervaloc`, `\intervalco`, `\intervalcc`
- the `exercise` environment now _behaves_ like a `subsection`
- the `solution` environment now _behaves_ like a `subsubsection`
- the `exercise` and `solution` environment are now correctly shown in the TOC
- rename colors prefix from "my" to "tua"

### 0.10.0

- the last column in the `conditions` environment now scales to the full width of the line
- add `\lxor` command
- add missing `\ensuremath` restriction in some math commands
- add TikZ style `overlaybox` that is intended to be used with `tikzmark`
- add `tcolorbox` package
- add custom `tcolorbox` box style `base`
- add new enumeration environment `enumeratelabel`

### 0.9.0

- add `amsfonts` package
- add `cancel` package
- add `tikzmark` library

### 0.8.0

- add `lmodern` package
- add `glossaries` package
- add `glossaries-extra` package
- add `autostyle` option to `csquotes`
- add hypersetup for the PDF author and PDF title among other things
- bump TikZ library `arrows` to `arrows.meta`
- add TiKZ library `backgrounds`, `calc`, `decorations.pathmorphing`, `decorations.pathreplacing` and `matrix`
- add custom lists `enumerateinline` and `enumeratekeywords`
- rename command `\mtupel` to `\mtuple`
- remove link coloring
- remove listing colors

### 0.7.0

- adjust spacing for `solution` and `exercise` environments
- add labels for `solution` and `exercise` environments of the form `sol:<index>` and `exe:<index>` respectively
- remove `listings` package, for a better support of the previous settings take a look at [moderncode](https://github.com/Smonman/moderncode)
- remove command `\lstinputpath`
- remove `tikz` style called `arrow`
- add `inline` option to `enumitem`
- set thousands separator for `siunix` to a whitespace

### 0.6.0

- add `\subtitle` command
- set defaults for `\title`, `\subtitle`, `\author` and `\matrikelnr` to be empty
- update exercise environments
- add `subtitle` key to exercise environments
- add `points` and `points/show` key to environments

### 0.5.1

- adjust spacing in `\msetmid`
- `\msetmid*` scales mid

### 0.5.0

- refactor commands:
  - `abs`
  - `norm`
  - `mset`
  - `msetmid`
  - `mtupel`
  - These commands now provide a consistent syntax for the starred versions. The starred versions scale vertically.
  - `mtupel` is now nestable
  - `definedas` now looks better
- add commands:
  - `ceil`
  - `floor`
- rename commands:
  - `mappliesto` to `appliesto`
  - `mdefinedas` to `definedas`
- remove commands:
  - `\msetmidsa`
- add latex indent config file to provide proper formatting of the `conditions` environment. To use this local config, make sure to use the `-l` switch. Read more [here](https://latexindentpl.readthedocs.io/en/latest/sec-indent-config-and-settings.html#localsettings-yaml-and-friends).
- add `siunix` package

### 0.4.0

- fix `conditions` being to wide
- add optional argument to `conditions` as the seperator, usable with `\sep`
- add packages `nicematrix`, `xltabular` and `multirow`
- new math commands `mappliesto` and `mdefinedas`
- remove array stretch
- new itemize environment for tables `tabitemize`

### 0.3.0

- add `\msetmidsa` command, a standalone mid symbol for the `\mset{}` and `\mset*{}` commands
- fix spacing error when no author is given

### 0.2.0

- add `\msetmid` command
- fix wrong primary language set
- add option to specify language for the document
- make `\mset` robust

### 0.1.2

- add `\mset*`
- removed `\msetempty` and `\mtupelempty`
- `\mtupel` now scales the angled brackets according to its elements

### 0.1.1

- add listings file path
- listings now show linebreaks resulted from long lines

### 0.1.0 first version
