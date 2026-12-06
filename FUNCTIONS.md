# Function guide

- Return to the [project README](README.md).
- Status: no functions or palettes have been added yet.
- Runnable examples will be added alongside the corresponding implementation.

## Function inventory

- No functions available yet.
- When functions are added, group them by their actual workflow step and link each name to its individual usage section below.
- List required setup before the functions that depend on it.

## Individual function documentation

- Add one section per implemented function using the following structure.
- Replace all placeholders with verified details from the implementation.

### `<function_name>()` — documentation template

- **Purpose:** task performed and when to use it.
- **Source:** path to the R file defining the function.
- **Requirements:** packages, required input files, and prerequisite functions.
- **Inputs:**
  - Each parameter's name and purpose.
  - Expected R type, dimensions, or file format.
  - Default value, allowed values, and units where relevant.
- **Outputs:**
  - Returned R type and structure.
  - Meaning of list elements, columns, or other returned components.
  - Files or plots written, including destination and overwrite behavior.
- **Usage:**
  - Show how to load the function.
  - Include a minimal runnable call with clearly identified example inputs.
  - Show how to inspect or use the returned result.
- **Notes:** assumptions, validation rules, and common input problems.

## Palettes

- No palettes available yet.
- For each supplied palette, document:
  - Stable palette name and saved file path.
  - Named colors and their values.
  - Intended categories and category order, if applicable.
  - How to load and apply the palette in R.

## Keeping this guide current

- Add each new function to the inventory and give it an individual usage section.
- Follow the actual analysis workflow rather than alphabetical order.
- Keep examples consistent with current parameter names and defaults.
- Match input and output descriptions to the function's Roxygen documentation.
- Update examples and dependencies whenever an existing function changes.
- Link new workflow steps and functions from the README.
