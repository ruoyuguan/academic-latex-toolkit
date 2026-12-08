# License and Attribution Notices

## HUST Course Assignment / Homework Template (`hust-homework.sty`, `main.tex`)

- **License**: LaTeX Project Public License, version 1.3c (**LPPL 1.3c**)
  Full license text: <https://www.latex-project.org/lppl/lppl-1-3c.txt>
- **Upstream Original Work**: Adapted from **HKUST Assignment Template** by
  **Yu Bo Zhao** (`yzhaodx@connect.ust.hk`), originally published on Overleaf
  under **LPPL 1.3c**.
- **Derived Work & Current Maintainer**: **Ruo-Yu Guan (关若禹)** (2026).

### Summary of Modifications (LPPL 1.3c Compliance)

This template is an independent derived work renamed to `hust-homework.sty` and
**HUST Course Assignment / Homework Template**, incorporating the following
modifications relative to the upstream HKUST Assignment Template:

1. Migrated compilation pipeline to **XeLaTeX** + `ctex` (`fontset=fandol`) and
   `unicode-math` (`Latin Modern Math`) for out-of-the-box cross-platform
   Chinese/English typesetting on Linux Overleaf containers.
2. Extracted all styling into `hust-homework.sty` and cleaned up duplicate/conflicting
   package loads (`natbib`, `enumerate`/`enumitem`, active `<`/`>` catcodes,
   unused macros).
3. Added one-line English/Chinese label switching (`\hwstyleen` / `\hwstylezh`),
   optional `Page / Total` footer (`\hwshowtotalpages`), optional problem titles,
   `\hwfigurebox` placeholder helper, `siunitx` physical units, and `aas_macros.sty`
   support.
4. Replaced HKUST branding with HUST cover metadata and `logos/hust-logo.png`,
   and replaced original sample exercises with de-identified placeholder problems.

In accordance with LPPL 1.3c, this modified work is distributed under LPPL 1.3c,
carries a distinct package name (`hust-homework.sty`), and is maintained by
Ruo-Yu Guan rather than the original upstream author.

---

## Third-Party & Institutional Notices

### 1. Institutional Emblem (`logos/hust-logo.png`)

The official university banner logo in `logos/hust-logo.png` remains the
property of Huazhong University of Science and Technology (HUST). It is bundled
solely for academic use by affiliated students and faculty and is **not**
covered by the LPPL 1.3c license above.

### 2. AAS Journal Macros (`aas_macros.sty`)

`aas_macros.sty` retains its original upstream attribution header and terms and
is not relicensed under LPPL 1.3c.
