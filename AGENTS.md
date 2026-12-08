# Project maintenance instructions

## Workspace and Git

- Working directory: `D:/Xiaonan/CODEX_projects/InfinityFlow_Inhouse_Pipeline`.
- Cloned repository: `D:/Xiaonan/CODEX_projects/InfinityFlow_Inhouse_Pipeline/InfinityFlow_Inhouse_Pipeline`.
- Make changes only within the D: working directory; do not modify the C: drive.
- Commit each completed change set and push it to the configured remote.
- Do not include unrelated user changes in commits.
- If Git reports dubious ownership, use a command-scoped `-c safe.directory=<repository path>` override rather than modifying global Git configuration on C:.

## Reusable R code

- Convert user-supplied scripts into reusable functions.
- Keep all reusable functions in the single root-level `InfinityFlow_Inhouse_Pipeline.R`, organized into logical workflow sections. Do not maintain duplicate function definitions in separate R files.
- Keep example driver scripts separate from function definitions.
- Preserve supplied palettes as named objects in the same single R file so one source() call loads everything.
- Revisit organization whenever function scripts are updated.

## Documentation

- Use detailed Roxygen comments for all functions.
- Include `@param` for every input parameter, with type, meaning, default, and constraints where relevant.
- Include `@return` describing output type, structure, and component meanings.
- Document dependencies, assumptions, side effects, and examples.
- Update `README.md` to explain how to use new or changed functions.
- Maintain `FUNCTIONS.md` as the root-level guide to all functions and individual usage examples.
- Order function descriptions and parameter tables logically by workflow, with stage sections and concise table entries. Use short bullets for setup notes when useful.
- Document only implemented behavior; label templates and future organization clearly.
