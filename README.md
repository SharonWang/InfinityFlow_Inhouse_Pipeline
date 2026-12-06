# InfinityFlow Inhouse Pipeline

- Reusable R functions for in-house InfinityFlow studies.
- Status: initial documentation; no functions or palettes have been added yet.

## Function guide

- **[All functions and individual usage examples](FUNCTIONS.md)**
- The guide will list functions in workflow order, with inputs, outputs, dependencies, and examples.

## Getting started

- Clone this repository.
- Open R in the repository directory.
- Once functions are available, follow the setup and examples in [FUNCTIONS.md](FUNCTIONS.md).
- Study-specific inputs, required packages, and output paths will be documented with each function.

## Organization

- `FUNCTIONS.md`: function inventory and individual usage instructions.
- `AGENTS.md`: conventions for maintaining this project.
- As code is added, use:
  - `R/`: reusable functions grouped by workflow step.
  - `scripts/`: short examples that call the reusable functions.
  - `palettes/`: reusable named palettes and their descriptions.
- Keep study-specific data and generated results outside the reusable source folders.

## Documentation conventions

- Convert supplied analysis scripts into reusable functions.
- Document every function with Roxygen comments:
  - Purpose and assumptions.
  - Every input parameter using `@param`.
  - Output type, structure, and meaning using `@return`.
  - Usage examples using `@examples`.
  - Dependencies and file-writing side effects, where applicable.
- Update this README and the function guide whenever functions change.
- Save supplied palettes with stable names for reuse across studies.
- Keep instructions short, logical, and organized with bullet points.
