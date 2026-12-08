# Project instructions

This project contains study materials and exercise solutions for the FGV EESP masterclass *Dynamic Structural Models*. See the [README](README.md) for the program, instructors, and materials.

- Write all project documentation in English. Follow the [naming standard](0-guidelines/standards/file-naming.md) for files and directories.
- Use the [project map](0-guidelines/mapping.md) and [standards index](0-guidelines/standards/README.md) when adding materials or solutions. Record the source of supplementary materials in the README.
- Keep exercise inputs and received data in the corresponding `DD-praticum/` folders under `2-exercises/0-input/`. Preserve original inputs and document new data sources.
- Keep instructors' examples in `2-exercises/0-examples/` under their original names. Record their provenance and any local adaptations.
- Keep solution code in `2-exercises/1-source/`. Write files only when needed, following the [output standard](0-guidelines/standards/outputs.md).
- Use project-relative paths and set a seed for simulations. When changing a solution, run the documented command and check the expected results. Document any dependencies that must be obtained separately.

## Filesystem permissions

- Limit persistent file changes to this project directory. Use system temporary directories for scratch work when needed.
- Treat local files outside this project as read-only. Read them only when needed for the current task and subject to system restrictions. For example, copy requested PDFs from Downloads into this project and leave the originals in place.
- These instructions document the project's access policy. The active Codex sandbox and macOS permissions enforce filesystem access.
