# Dynamic Structural Models

Study materials for the masterclass *Identification and Estimation of Dynamic Structural Models with Applications in Optimal Contracting, Auctions and Market Microstructure*, announced by the Econometric Society for December 7–10, 2026 at FGV EESP in São Paulo. The course is taught in English. [FGV EESP program](https://eesp.fgv.br/evento/masterclass-dynamic-structural-models)

**Instructors** — Robert A. Miller (Carnegie Mellon University) and Aaron Barkley (University of Melbourne). [FGV EESP announcement](https://eesp.fgv.br/evento/masterclass-dynamic-structural-models)

The [course materials site](https://comlabgames.com/FGV-2026/) was unavailable when checked on December 4, 2026. The schedule below was verified against the FGV EESP program.

## Program

| Day | Lectures | Computational practicum |
| --- | --- | --- |
| Dec 7 | Continuous choices in competitive equilibrium and discrete choices | Introduction to structural estimation |
| Dec 8 | Dynamic discrete choice, identification, and estimation | Estimation using conditional choice probabilities (CCPs) |
| Dec 9 | Dynamic games, unobserved heterogeneity, and finite dependence | Estimation of dynamic games |
| Dec 10 | Optimal contracting, auctions, procurement, and market microstructure | Estimation of moral hazard models |

## Slides by day

| Day | Lecture decks in original order | Practicum deck |
| --- | --- | --- |
| 1 | [Static Beginnings](1-slides/01-01-static-beginnings.pdf), [Continuous Choices](1-slides/01-02-continuous-choices.pdf), [Discrete Choices](1-slides/01-03-discrete-choices.pdf) | [Continuous Choices](1-slides/01-praticum-continuous-choices.pdf) |
| 2 | [Representation and Identification](1-slides/02-01-representation-and-identification.pdf), [Conditional Choice Probability Estimators](1-slides/02-02-conditional-choice-probability-estimators.pdf), [Counterfactuals](1-slides/02-03-counterfactuals.pdf) | [Dynamic Discrete Choice and CCP Estimation](1-slides/02-praticum-dynamic-discrete-choice-and-ccp-estimation.pdf) |
| 3 | [Dynamic Games](1-slides/03-01-dynamic-games.pdf), [Finite Dependence](1-slides/03-02-finite-dependence.pdf), [Unobserved Heterogeneity](1-slides/03-03-unobserved-heterogeneity.pdf) | [Dynamic Games](1-slides/03-praticum-dynamic-games.pdf) |
| 4 | [Optimal Contracting](1-slides/04-01-optimal-contracting.pdf), [Dynamic Auctions](1-slides/04-02-dynamic-auctions.pdf), [Market Microstructure](1-slides/04-03-market-microstructure.pdf) | [Moral Hazard](1-slides/04-praticum-moral-hazard.pdf) |

## Repository layout

| Directory | Contents |
| --- | --- |
| [`0-guidelines/`](0-guidelines/README.md) | Mission, project map, tools, and standards. |
| [`0-bibliography/`](0-bibliography/bibliography.md) | Reading list with local PDFs, publication details, and source links. |
| [`1-slides/`](1-slides/) | Twelve lecture decks and four practicum decks, organized by course day. |
| [`2-exercises/0-input/`](2-exercises/0-input/) | Assignments, starter scripts, and received CSV files in matching practicum folders. |
| [`2-exercises/0-examples/`](2-exercises/0-examples/) | Four R examples from the masterclass, grouped by practicum with local data paths where needed. |
| [`2-exercises/1-source/`](2-exercises/1-source/) | Exercise solutions grouped by practicum. |
| [`2-exercises/2-output/`](2-exercises/2-output/) | The write-up, figures, and table fragments for each practicum share one output folder. |


The [bibliography catalog](0-bibliography/bibliography.md#readings-from-the-slides) indexes references found in the lecture and practicum slides, with slide locations, local PDFs, version notes, and source links.

## Practicum 1

*Estimating a Consumption Euler Equation* is the first practicum from the FGV EESP masterclass. The received `Practicum1_ContChoice` bundle contains the [student worksheet](2-exercises/0-input/01-praticum/Student_Worksheet.pdf), [starter scripts for R, Julia, and MATLAB](2-exercises/0-input/01-praticum/), and the [simulated data](2-exercises/0-input/01-praticum/ContinuousChoices_simulated.csv).

Run the original starter scripts from `2-exercises/0-input/01-praticum/` so they can find the CSV by filename. The Julia starter requires `CSV` and `DataFrames`. Run the completed R script from the project root to regenerate the two figures.

```sh
Rscript --vanilla 2-exercises/1-source/01-praticum/ContinuousChoices_practicum_starter.R
```

The [compiled write-up](2-exercises/2-output/01-praticum/01-practicum.pdf), [main TeX source](2-exercises/2-output/01-praticum/01-practicum.tex), figures, and [descriptive table source](2-exercises/2-output/01-praticum/exercise-01-descriptive-statistics.tex) share the same output folder. The TeX source lists the XeLaTeX build command.

## Running the R examples

From the project root, pass the example script path to `Rscript --vanilla`.

```sh
Rscript --vanilla 2-exercises/0-examples/02-praticum/BusEngineCCP_FGVEESP2026.R
```

- `BusEngineCCP_FGVEESP2026.R` reads `BusEngineCCP_data.csv` from `2-exercises/0-input/02-praticum/`. The received copy with the ` (1)` suffix has the same SHA-256 hash.
- `ContinuousChoices_FGVEESP2026.R` uses four FRED series. The materials include `A794RX0Q048SBEA.csv` in `03-praticum/` and `DTB3.csv` in `04-praticum/` under `2-exercises/0-input/`. For a local run, save the two missing series as `DGS10.csv` and `CPIAUCSL.csv` under `2-exercises/0-input/01-praticum/`. With internet access, set `readLocal <- FALSE` to read all four series directly from FRED. [DGS10](https://fred.stlouisfed.org/series/DGS10) and [CPIAUCSL](https://fred.stlouisfed.org/series/CPIAUCSL)
- `DynamicGames_FGVEESP2026.R` and `MoralHazard_FGVEESP2026.R` simulate their own data.
