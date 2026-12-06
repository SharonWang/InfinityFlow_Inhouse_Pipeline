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
- Group function files logically by workflow step under `R/` as functions are added.
- Keep example driver scripts separate from function definitions.
- Preserve supplied palettes in reusable named files under `palettes/`.
- Revisit organization whenever function scripts are updated.

## Documentation

- Use detailed Roxygen comments for all functions.
- Include `@param` for every input parameter, with type, meaning, default, and constraints where relevant.
- Include `@return` describing output type, structure, and component meanings.
- Document dependencies, assumptions, side effects, and examples.
- Update `README.md` to explain how to use new or changed functions.
- Maintain `FUNCTIONS.md` as the root-level guide to all functions and individual usage examples.
- Order the guide logically by workflow and prefer bullet points over long prose.
- Document only implemented behavior; label templates and future organization clearly.
