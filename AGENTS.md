# AGENTS.md

## Project overview
- This repository is a Typst document that renders a single PDF.
- Source of truth: `future-of-agentic-ai-software-development.typ`.
- Assets live in `images/` and are referenced by relative path.
- There are no tests, linters, or build scripts checked in.

## Build, lint, test commands

### Build the PDF
- `typst compile future-of-agentic-ai-software-development.typ future-of-agentic-ai-software-development.pdf`
- Output defaults to PDF if the output file is omitted, but be explicit.

### Watch mode
- `typst watch future-of-agentic-ai-software-development.typ future-of-agentic-ai-software-development.pdf`

### Linting
- No lint tooling is configured.
- If adding lint in the future, document it here and keep it deterministic.

### Tests
- No test suite is present.
- There is no single-test command.

## File layout
- `future-of-agentic-ai-software-development.typ`: main Typst document.
- `future-of-agentic-ai-software-development.pdf`: compiled output.
- `images/`: JPEG/PNG assets referenced by the document.
- `fallout-dossier-pdf.css`: PDF styling reference used outside Typst.

## Typst style guidelines

### Imports and modules
- Prefer `#let` for reusable values and functions at the top of the file.
- Group definitions by purpose: fonts, colors, page setup, text styles, helpers.
- Keep document content below style/utility definitions.

### Formatting and structure
- Use 2-space indentation inside blocks and argument lists.
- Keep line lengths readable; wrap long paragraphs manually.
- Separate major sections with blank lines for visual scanning.
- Prefer explicit named arguments for clarity, especially in `#set` and `#show`.

### Naming conventions
- Constants: use `kebab-case` with prefixes when helpful (e.g., `c-` for colors).
- Functions: use descriptive lower-case names (e.g., `blockquote`).
- Fonts: keep font variables in `*-font` form.
- Assets: keep filenames kebab-case and match references in the Typst file.

### Text styles
- Typography is centralized via `#set text` and `#show heading` rules.
- Avoid inline styling; extend or adjust shared styles when necessary.
- Use `#show strong` for bolding because the body font lacks bold.

### Layout and spacing
- Use `#set page` and `#set par` for global layout defaults.
- Prefer `block` and `align` helpers to keep layout consistent.
- Keep visual spacing consistent with the existing heading rules.

### Color and theme
- Colors are defined once using `#let c-*` constants.
- Use `c-paper` for background fill and `c-ink` for primary text.
- Reserve `c-pip` for accents and section rules.
- Use `c-muted` for secondary headings or de-emphasized text.

### Images
- Use `#image("./images/..." )` with relative paths.
- Centralize image styling with `#show image`.
- If changing image size, prefer explicit width parameters at the call site.

### Content structure
- Use Typst headings (`=`, `==`, `===`) to organize sections.
- Keep bullet lists short and aligned with the narrative flow.
- For callouts, use the `blockquote` helper to match the visual style.

### Error handling and safety
- Typst errors are often due to missing files or invalid arguments.
- Verify asset paths and filenames before compiling.
- Avoid deleting or renaming assets without updating references.

## Repository-specific conventions

### Document flow
- The document progresses: before AI -> current -> future -> summary.
- Insert page breaks with `#pagebreak()` at major transitions.
- Keep new sections aligned with the existing narrative arc.

### Reusable helpers
- `blockquote` is a helper for callout blocks; reuse it instead of re-styling.
- Heading styles are defined with `#show heading.where(level: X)`.

### Fonts
- Body: `Special Elite`.
- Headings: `Oswald`.
- Monospace: `Liberation Mono`, `Consolas`, `Courier New`.
- If adding new text styles, keep the typography consistent.

## Agent workflow expectations

### Make minimal, reversible changes
- Keep edits localized to the Typst file unless new assets are required.
- Avoid reformatting unrelated sections.

### Keep outputs deterministic
- Do not introduce non-deterministic content or timestamps.
- If you regenerate the PDF, note it explicitly in the change summary.

### When adding new assets
- Use descriptive kebab-case filenames.
- Store all new images under `images/`.
- Update the Typst references in the same change.

## Missing tooling

The repo does not include:
- Package managers (npm, pip, cargo, etc.).
- A test runner.
- Linters or formatters.

If any of these are added later, document the exact commands and versions
here, including how to run a single test or a narrowed check.
