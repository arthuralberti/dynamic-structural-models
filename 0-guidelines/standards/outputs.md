# Outputs

- Save a file only when it is required by an assignment, used by a write-up or presentation, or needed to verify a result. Keep routine diagnostics in the console and create logs only when needed for those purposes.
- Save retained exercise outputs in `2-exercises/2-output/`. Use a temporary directory for scratch files. Set destinations explicitly for tables, figures, logs, and other files so an exercise run leaves the project root, inputs, and source directories free of generated artifacts.
- Follow the [file naming standard](file-naming.md). Add an exercise-specific subdirectory when several files belong together. Regenerate results by rerunning the solution with the intended output path.
- Keep each practicum's main TeX source, final PDF, table fragments, and figures at the top level of its `DD-praticum/` output folder. Keep LaTeX build intermediates in the ignored `.build/` directory.
- Document the generating script, command, inputs, dependencies, and files produced. Record the seed and numerical choices that affect reproducibility. When checking against an article or instructor example, record the reference and results checked.
- Verify that a run creates only the intended files and that the tables and figures cited in the solution match the saved files.
