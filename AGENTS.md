# Instructions for Codex

This is a **design exploration**, not a template library implementation.

- Read the current GitHub issue before changing code.
- Implement all three variants in Typst using upstream sources appropriately. Clearly document what is adapted or recreated and their licenses; do not claim an approximation is an untouched upstream template.
- Keep exactly the same slide content in the same order for all three.
- Prioritize mathematical accuracy, readability, valid equations, and content-grounded figures.
- Avoid fake experimental results; all synthetic charts must be clearly labeled illustrative.
- Render and visually inspect all slides, correct overflows, verify labels and equations.
- Commit PDFs, individual PNG slide previews, mobile-readable contact sheets, and comparison images directly into the repository. Do not use transient CI artifacts or GitHub Actions for the prototypes.
- Keep `previews/README.md` as the navigation page with embedded relative-path PNG images.
- Do not build a permanent package, publish to Typst Universe, add GitHub workflows, or choose the winning theme.
- Commit changes to a feature branch and open a pull request for user review.
