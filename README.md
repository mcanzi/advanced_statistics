# Advanced Statistics

Slides and tutorials for Advanced Statistics by Dr Massimiliano Canzi: a refresher of the [Statistics](https://mcanzi.de/statistics/) course, generalised additive (mixed) models, random forests, power analysis by simulation, factor and cluster analysis, and figures for publication.

| | Session |
|---|---|
| 1 | Statistics refresher |
| 2 | Generalised additive models |
| 3 | Generalised additive mixed models |
| 4 | GAMMs in practice |
| 5 | Random forests |
| 6 | Random forests in practice |
| 7 | Power analysis |
| 8 | Factor analysis |
| 9 | Factor analysis in practice |
| 10 | Cluster analysis |
| 11 | Cluster analysis in practice |
| 12 | Figures for publication |

The slides are online at [mcanzi.de/advanced_statistics](https://mcanzi.de/advanced_statistics/01_refresher.html). `docs/index.html` is the course page at [mcanzi.de/advanced_statistics](https://mcanzi.de/advanced_statistics/), which mcanzi/mcanzi.github.io builds. Participants install the course packages with [{konstats}](https://mcanzi.de/konstats/), which session 1 introduces together with {simling}. The course works on its own: start with session 1, which installs everything and reviews the models of Statistics that the later sessions build on.

## Tutorials

The hands-on sessions (4, 6, 9 and 11) come with a tutorial: the tasks of the slides as exercises, with an empty chunk for each answer, and a last section that goes beyond the slides. The slides and the tutorials work on their own or together. The tutorials are Quarto documents; the sources, with solutions, are in `source/tutorials`, a Quarto project of its own. Render `source/tutorials/render_tutorials.qmd` to check that every solution runs and to write the participants' sheets into `docs/tutorials`. The same sheets are in {konstats}, so `konstats::get_tutorial(4, ".", course = "advanced")` copies one into a project folder.

## Rendering the slides

All data sets come from [{simling}](https://mcanzi.de/simling/), a package of simulated linguistic data whose help pages give the true model behind each data set: `lexical_decision_l2` (sessions 1 and 12), `price_f2` (2 and 3), `pupil_noise` (4), `td_deletion` (5), `accent` (6), `naming_pilot` (7), `language_attitudes` (8), `web_registers` (9 and 11) and `korean_stops` (10).

The sessions are [Quarto](https://quarto.org) revealjs decks (`source/*.qmd`). Run `quarto render` in `source` to render every session into `docs`, which GitHub Pages serves; `quarto render 05_random_forests.qmd`, or the Render button in RStudio, renders a single one. The options all sessions share (slide size, transitions, chunk defaults) are in `source/theme.yml`, which comes from mcanzi/theme and which `source/_quarto.yml` loads; each session's YAML has only its title, subtitle and footer. The decks use the shared theme from [mcanzi/theme](https://github.com/mcanzi/theme). The lightbulb or `T` switches between dark and light mode. Press `W` to pause or resume the dachshund on the QR codes. The decks work offline. Headings are in Charis, text in Fira Sans and code in Fira Mono, which cover the IPA. `source/theme.R` sets the plot colours and defines two functions for chunks with `results: asis`: `animate_plot()` draws a ggplot whose layers, marked with `enter()` or `enter_by()`, appear one after another or on a click, and `frames()` stacks a list of ggplots on one slide, so that each click shows the next one. In sessions 1 to 11, every plot whose code is not on the slides is animated; session 12 shows what its code draws. `source/slides_setup.R` has the animated plots that several sessions share: `acf_plot()`, `accuracy_plot()`, `scree_plot()` and `heat_map()`. The fonts are in `source/fonts` (declared in `source/fonts.css`) and are embedded in each HTML file.

The tutorials are a Quarto project of their own (`source/tutorials/_quarto.yml`), so they take neither the options nor the output folder of the slides. Each has everything it needs in its own header, because participants get the file alone.

Requires [Quarto](https://quarto.org) (bundled with RStudio) and `konstats` (`install.packages("konstats", repos = c("https://mcanzi.r-universe.dev", "https://cloud.r-project.org"))`). `konstats::install_course("advanced")` installs the packages of the course: `simling`, `tidyverse`, `broom`, `lme4`, `lmerTest`, `patchwork`, `ggeffects`, `ggrepel`, `ggridges`, `mgcv`, `tidygam`, `itsadug`, `rpart`, `ranger`, `simr`, `psych`, `GPArotation`, `lavaan`, `cluster` and `mclust`. The animated plots need `svglite`, `xml2` and `jsonlite`. Optional: `qrcode` (QR codes), `ragg` and `systemfonts` (Fira Sans in the figures).

## Licence

Course materials © Massimiliano Canzi, licensed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) (see `LICENSE.md`). Code is licensed under the MIT License (see `LICENSE-CODE.md`). The fonts used in the slide theme (Charis, with fewer characters and renamed Theme Serif, Fira Sans, Fira Mono, Reenie Beanie) are licensed under the SIL Open Font License 1.1 (see `source/fonts/OFL-*.txt`). The contour lines behind the slides are drawn from the Terrain Tiles on AWS: SRTM data courtesy of the U.S. Geological Survey, and produced using Copernicus data and information funded by the European Union - EU-DEM layers.
