# academic-latex-toolkit

A curated, Overleaf-ready collection of **XeLaTeX-first** academic LaTeX templates crafted for physics and astronomy research & coursework — covering an A0 three-column conference poster, group meeting Beamer slides with `pympress` dual-screen notes, a bilingual institutional recommendation letter, a dual-cover course paper / technical report, and a coursework assignment template. Every template uses open-source cross-platform fonts (`ctex` + `Fandol`) and compiles cleanly at low peak memory (~200–290 MB) on both Overleaf and local TeX Live installations.

一套面向物理与天文科研及课程场景的 **Overleaf 开箱即用 LaTeX 模板工具箱**，涵盖三栏竖版 A0 学术会议海报、支持 `pympress` 双屏演讲者模式的组会 Beamer 幻灯片、中英双模式官方信头学术推荐信、中英双封面课程论文/研究报告，以及日常课程作业模板。全部模板默认针对 **XeLaTeX** 与开源中英文字体优化（峰值内存仅约 200–290 MB），可稳定运行于云端及自部署 Overleaf 环境与本地 TeX Live。

- **Author / Maintainer**: Ruo-Yu Guan (关若禹) · School of Physics / National Gravitation Laboratory / Department of Astronomy, Huazhong University of Science and Technology
- **Recommended Compiler**: `XeLaTeX` (also compatible with `LuaLaTeX`; do not use `pdfLaTeX`)
- **Licenses**: MIT License for original templates (`course-homework/` adapted under **LPPL 1.3c**; see [LICENSE](LICENSE) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md))

---

## Templates / 模板一览

| Template | Directory | Compiler | Peak RAM | License | Highlights |
| --- | --- | --- | --- | --- | --- |
| **A0 Three-Column Conference Poster** | [`poster-a0-three-column/`](poster-a0-three-column/) | `XeLaTeX` + `BibTeX` | ~290 MB | MIT | Portrait A0 (`841 × 1189 mm`), Gemini 3-column grid, 2×2 corner institutional header, optional paper QR code, defensive font fallbacks, AAS/ADS bibliography |
| **Group Meeting Beamer Slides** | [`beamer-group-meeting/`](beamer-group-meeting/) | `XeLaTeX` + `BibTeX` | ~210 MB | MIT | 16:9 default with 1-line 4:3 toggle, classic `Copenhagen` deep-colored blocks + Palatino/Euler math, bottom-right `n/N` numbering, independent Backup numbering, 1-line `pympress` dual-screen notes (with XeLaTeX color-stack fix) |
| **Bilingual Recommendation Letter** | [`recommendation-letter/`](recommendation-letter/) | `XeLaTeX` | ~200 MB | MIT | 1-line Chinese (`\letterlangzh`) / English (`\letterlangen`) typography switch, centered official HUST banner letterhead + HUST-blue double rule, symmetric footer, optional electronic signature slot |
| **Course Paper & Technical Report** | [`course-paper/`](course-paper/) | `XeLaTeX` + `BibTeX` | ~206 MB | MIT | 1-line switch between HUST Chinese course-paper cover (`\paperstylezh`) and minimal English report cover (`\paperstyleen`), optional `\paperenglishcaptions` for EN body under ZH cover, clean `hidelinks` ToC/citations, equations, three-line tables, figure placeholders & ADS macros |
| **Course Assignment / Homework** | [`course-homework/`](course-homework/) | `XeLaTeX` + `BibTeX` | ~206 MB | LPPL 1.3c | Adapted from *HKUST Assignment Template* (Yu Bo Zhao); clean centered cover, breakable gray-header `tcolorbox` `Problem` / `Solution`, 1-line EN/ZH label switch (`\hwstyleen` / `\hwstylezh`), Python `listings` syntax highlighting, optional `Page / Total` footer |

---

## Previews / 视觉预览

### 1. A0 Three-Column Conference Poster (`poster-a0-three-column/`)

<p align="center">
  <img src="previews/poster-a0-preview.png" alt="A0 Three-Column Conference Poster Preview" width="460">
</p>

### 2. Group Meeting Beamer Slides (`beamer-group-meeting/`)

| Title Slide (16:9) | Content Blocks & Citations | `pympress` Dual-Screen Presenter Mode |
| :---: | :---: | :---: |
| <img src="previews/beamer-title-preview.png" alt="Beamer Title Slide" width="280"> | <img src="previews/beamer-blocks-preview.png" alt="Beamer Content Blocks" width="280"> | <img src="previews/beamer-pympress-preview.png" alt="Beamer Dual-Screen Notes" width="280"> |

### 3. Bilingual Recommendation Letter (`recommendation-letter/`)

| Chinese Mode (`\letterlangzh`) | English Mode (`\letterlangen`) |
| :---: | :---: |
| <img src="previews/letter-zh-preview.png" alt="Chinese Recommendation Letter" width="380"> | <img src="previews/letter-en-preview.png" alt="English Recommendation Letter" width="380"> |

### 4. Course Paper & Technical Report (`course-paper/`)

| Chinese Course Paper Cover (`\paperstylezh`) | English Report Cover (`\paperstyleen`) | Tables & Figure Placeholders |
| :---: | :---: | :---: |
| <img src="previews/coursepaper-zh-cover.png" alt="Chinese Course Paper Cover" width="280"> | <img src="previews/coursepaper-en-cover.png" alt="English Technical Report Cover" width="280"> | <img src="previews/coursepaper-body.png" alt="Course Paper Tables and Figures" width="280"> |

### 5. Course Assignment / Homework (`course-homework/`)

| Assignment Cover | Problems, Derivations & Code | Figures, Tables & Proof |
| :---: | :---: | :---: |
| <img src="previews/homework-cover.png" alt="Homework Cover" width="280"> | <img src="previews/homework-p1.png" alt="Homework Problems and Code" width="280"> | <img src="previews/homework-p2.png" alt="Homework Figures and Tables" width="280"> |

---

## Quick Start / 快速开始

### Option A: Overleaf (Cloud or Self-Hosted)

1. Package all 5 templates into flat-root Overleaf `.zip` archives (`main.tex` at the zip root, with zero `.DS_Store` or build clutter):
   ```bash
   ./scripts/build-overleaf-zips.sh
   ```
   Archives are written to `dist/`:
   - `dist/HUST-NGL-ISRA2026-Poster-Template-Overleaf.zip`
   - `dist/HUST-NGL-GroupMeeting-Beamer-Template-Overleaf.zip`
   - `dist/HUST-NGL-Recommendation-Letter-Template-Overleaf.zip`
   - `dist/HUST-NGL-CoursePaper-Template-Overleaf.zip`
   - `dist/HUST-NGL-Homework-Template-Overleaf.zip`
2. On Overleaf, choose **New Project → Upload Project** and upload the desired `.zip`.
3. Open **Menu → Compiler** and switch the compiler to **`XeLaTeX`** (required; `pdfLaTeX` is not supported, and `XeLaTeX` avoids out-of-memory kills in ~1 GB self-hosted Overleaf containers where `LuaLaTeX` + CJK + OpenType math can exceed 1.4 GB).
4. Edit the clearly marked metadata and placeholder sections in `main.tex`. See each template's own `README.md` for full customization notes.

### Option B: Local Compilation (TeX Live 2023+ / MacTeX)

```bash
# 1. Conference Poster
cd poster-a0-three-column
xelatex main.tex && bibtex main && xelatex main.tex && xelatex main.tex

# 2. Group Meeting Beamer
cd ../beamer-group-meeting
xelatex main.tex && bibtex main && xelatex main.tex && xelatex main.tex

# 3. Recommendation Letter
cd ../recommendation-letter
xelatex main.tex && xelatex main.tex

# 4. Course Paper & Technical Report
cd ../course-paper
xelatex main.tex && bibtex main && xelatex main.tex && xelatex main.tex

# 5. Course Assignment / Homework
cd ../course-homework
xelatex main.tex && bibtex main && xelatex main.tex && xelatex main.tex
```

---

## Adapting for Other Institutions / 其他单位适配

All templates work out of the box for any institution:
- **Poster** (`poster-a0-three-column/`): replace the 4 emblem files under `logos/` (or adjust their layout in `personal-poster.sty`) and edit `\institute{...}` in `main.tex`.
- **Beamer** (`beamer-group-meeting/`): contains no institutional logo files; edit `\institute{...}` in `main.tex`.
- **Recommendation Letter** (`recommendation-letter/`): replace `logos/hust-logo.jpg` with your university's horizontal banner logo and edit `\letterfooter{...}` / signature fields in `main.tex`.
- **Course Paper** (`course-paper/`): replace `logos/hust-wordmark.png` (or clear `\paperlogo{}`) and customize `\paperunivsubtitle{...}`.
- **Course Homework** (`course-homework/`): replace `logos/hust-logo.png` (or clear `\hwlogo{}`) and update `\hwcourse{...}`.

---

## Repository Structure / 目录结构

```text
academic-latex-toolkit/
├── README.md
├── LICENSE
├── THIRD_PARTY_NOTICES.md
├── .gitignore
├── scripts/
│   └── build-overleaf-zips.sh       # Generates 5 flat-root Overleaf .zip archives into dist/
├── previews/                        # Rendered PNG previews shown above
├── poster-a0-three-column/          # Portrait A0 three-column conference poster template (MIT)
├── beamer-group-meeting/            # 16:9 / 4:3 group meeting Beamer + pympress notes (MIT)
├── recommendation-letter/           # Bilingual (ZH/EN) official letterhead recommendation letter (MIT)
├── course-paper/                    # Dual-cover (ZH/EN) course paper & technical report (MIT)
└── course-homework/                 # Course assignment / homework template (LPPL 1.3c)
```

---

## License & Attribution / 开源协议与徽标声明

- **Original Template Code** (`poster-a0-three-column/`, `beamer-group-meeting/`, `recommendation-letter/`, `course-paper/`, `scripts/`): Copyright © 2026 **Ruo-Yu Guan (关若禹)**, released under the [MIT License](LICENSE).
- **Derived Homework Template** (`course-homework/`): Adapted from *HKUST Assignment Template* by **Yu Bo Zhao** (Overleaf) and distributed under **LPPL 1.3c** (see [`course-homework/LICENSE.md`](course-homework/LICENSE.md) and [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)).
- **Third-Party Files**: `beamerthemegemini.sty` / `beamercolorthememsu.sty` (adapted from [anishathalye/gemini](https://github.com/anishathalye/gemini), MIT) and `aas_macros.sty` / `aasposter.bst` retain their original upstream notices.
- **Institutional Emblems**: Files inside `*/logos/` belong to Huazhong University of Science and Technology (HUST) and its affiliated schools/laboratories. They are provided solely for academic use by affiliated members and are **not** covered by the MIT or LPPL licenses.
