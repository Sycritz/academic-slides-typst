# Academic Slides — Typst

A Typst-first academic presentation design exploration, intended for mathematics, statistics, machine learning, paper reviews, and scientific research talks.

**Current phase: visual prototypes only.** No final template or package has been selected.

## Three design directions
1. **Minimalist Academic** — faithful visual study of Pascal Michaillat's minimalist Beamer slides, recreated in native Typst.
2. **Sci-Brain** — native Typst scientific layout direction informed by [sci-brain-slides](https://github.com/GiggleLiu/sci-brain-slides).
3. **Calmly** — native Typst academic direction using [calmly-touying](https://typst.app/universe/package/calmly-touying/).

All use the same technical content, a restrained institutional palette (burgundy, white, charcoal), and 16:9 slides.

## Visual previews (mobile-friendly)
The first prototype must commit rendered files into `previews/`. Start browsing at **[`previews/README.md`](previews/README.md)** when available. The gallery should contain: all individual slide PNGs, a full PDF for each variant, three contact sheets, and side-by-side comparison images for every slide type.

See the first GitHub issue for scope and acceptance criteria.

No workflows, publishing, or reusable package API are required in this phase.

## Prototype status

The working prototypes share the source in `shared/content/slides.typ`. The Minimalist and Sci-Brain directions are independent recreations inspired by their respective upstream designs. The Calmly direction uses `calmly-touying` 0.1.0 and Touying 0.6.1 (both MIT). The Sci-Brain source is MIT licensed. Synthetic plots and table values are illustrative.

Compile with Typst 0.14.2 and ImageMagick installed, then run `scripts/setup.sh` and `scripts/render.sh`. Calmly requires its Typst packages in the package cache or access to the Typst package registry. The gallery is at `previews/README.md`.

Sources: [Michaillat's minimalist Beamer slides](https://github.com/pmichaillat/beamer-presentation), [sci-brain-slides](https://github.com/GiggleLiu/sci-brain-slides), [calmly-touying](https://github.com/YHan228/calmly-touying).
