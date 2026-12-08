# academic-latex-toolkit

![Compiler](https://img.shields.io/badge/Compiler-XeLaTeX%20(Recommended)-00274C)
![Overleaf](https://img.shields.io/badge/Overleaf-Ready-47A141)
![TeX Live](https://img.shields.io/badge/TeX%20Live-2023%2B-informational)
![License](https://img.shields.io/badge/License-MIT%20%26%20LPPL%201.3c-blue)

A curated collection of **XeLaTeX-first**, Overleaf-ready academic LaTeX templates for physics and astronomy research & coursework. Every template relies solely on open-source cross-platform fonts (`ctex` + `Fandol`) and compiles cleanly at low peak memory (~200–290 MB) on both cloud/self-hosted Overleaf and local TeX Live.

一套面向物理与天文科研及课程场景的 **Overleaf 开箱即用 LaTeX 模板工具箱**。全部模板均基于开源跨平台字体（`ctex` + `Fandol`）与 **XeLaTeX** 深度优化，峰值内存仅约 **200–290 MB**，可在云端/自部署 Overleaf 与本地 TeX Live 环境中零依赖、零警告编译。

- **Author / Maintainer**：Ruo-Yu Guan (关若禹) · School of Physics / National Gravitation Laboratory / Department of Astronomy, Huazhong University of Science and Technology
- **Licenses**：MIT License for original templates；`course-homework/` adapted under **LPPL 1.3c**（详见 [LICENSE](LICENSE) 与 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)）

> [!IMPORTANT]
> **Overleaf Compiler Setup / 编译器必做设置**：All templates require **`XeLaTeX`**（打开左上角 **Menu → Compiler → `XeLaTeX`**）. Do **not** use `pdfLaTeX`; `XeLaTeX` also prevents out-of-memory kills on ~1 GB self-hosted Overleaf containers where `LuaLaTeX` + CJK can exceed 1.4 GB.

---

## Templates / 模板一览

| Template | Directory | Compiler | Peak RAM | License | Highlights |
| --- | --- | --- | :---: | :---: | --- |
| **A0 Conference Poster** | [`poster-a0-three-column/`](poster-a0-three-column/) | `XeLaTeX` + `BibTeX` | ~290 MB | MIT | Portrait A0 (`841 × 1189 mm`), Gemini 3-column grid, 2×2 corner header, optional paper QR code, defensive font fallbacks, AAS/ADS bibliography |
| **Group Meeting Beamer** | [`beamer-group-meeting/`](beamer-group-meeting/) | `XeLaTeX` + `BibTeX` | ~210 MB | MIT | 16:9 / 4:3 1-line toggle, classic `Copenhagen` blocks + Palatino/Euler math, `n/N` numbering, independent Backup counter, `pympress` dual-screen notes (color-stack fixed) |
| **Recommendation Letter** | [`recommendation-letter/`](recommendation-letter/) | `XeLaTeX` | ~200 MB | MIT | 1-line ZH (`\letterlangzh`) / EN (`\letterlangen`) typography switch, centered HUST banner + double rule, optional e-signature slot, auto multi-page numbering |
| **Course Paper / Report** | [`course-paper/`](course-paper/) | `XeLaTeX` + `BibTeX` | ~210 MB | MIT | 1-line ZH course cover (`\paperstylezh`) / EN report cover (`\paperstyleen`) toggle, optional `\paperenglishcaptions`, clean `hidelinks` ToC, three-line tables & ADS macros |
| **Course Assignment** | [`course-homework/`](course-homework/) | `XeLaTeX` + `BibTeX` | ~210 MB | LPPL 1.3c | Adapted from *HKUST Assignment Template* (Yu Bo Zhao); clean cover, breakable `tcolorbox` `Problem` / `Solution`, EN/ZH label toggle, Python `listings` & `Page / Total` option |

---

## Previews / 视觉预览

### 1. A0 Three-Column Conference Poster — [`poster-a0-three-column/`](poster-a0-three-column/)

<p align="center">
  <img src="previews/poster-a0-preview.png" alt="A0 Three-Column Conference Poster Preview" width="460">
</p>

### 2. Group Meeting Beamer Slides — [`beamer-group-meeting/`](beamer-group-meeting/)

| Title Slide (16:9) | Content Blocks & Citations | `pympress` Dual-Screen Presenter Mode |
| :---: | :---: | :---: |
| <img src="previews/beamer-title-preview.png" alt="Beamer Title Slide" width="280"> | <img src="previews/beamer-blocks-preview.png" alt="Beamer Content Blocks" width="280"> | <img src="previews/beamer-pympress-preview.png" alt="Beamer Dual-Screen Notes" width="280"> |

### 3. Bilingual Recommendation Letter — [`recommendation-letter/`](recommendation-letter/)

| Chinese Mode (`\letterlangzh`) | English Mode (`\letterlangen`) |
| :---: | :---: |
| <img src="previews/letter-zh-preview.png" alt="Chinese Recommendation Letter" width="380"> | <img src="previews/letter-en-preview.png" alt="English Recommendation Letter" width="380"> |

### 4. Course Paper & Technical Report — [`course-paper/`](course-paper/)

| Chinese Course Paper Cover (`\paperstylezh`) | English Report Cover (`\paperstyleen`) | Tables & Figure Placeholders |
| :---: | :---: | :---: |
| <img src="previews/coursepaper-zh-cover.png" alt="Chinese Course Paper Cover" width="280"> | <img src="previews/coursepaper-en-cover.png" alt="English Technical Report Cover" width="280"> | <img src="previews/coursepaper-body.png" alt="Course Paper Tables and Figures" width="280"> |

### 5. Course Assignment / Homework — [`course-homework/`](course-homework/)

| Assignment Cover | Problems, Derivations & Code | Figures, Tables & Proof |
| :---: | :---: | :---: |
| <img src="previews/homework-cover.png" alt="Homework Cover" width="280"> | <img src="previews/homework-p1.png" alt="Homework Problems and Code" width="280"> | <img src="previews/homework-p2.png" alt="Homework Figures and Tables" width="280"> |

---

## Quick Start / 快速开始

### Option A: Overleaf（云端或自部署 Overleaf）

1. **获取扁平根目录 `.zip` 包**：可直接从 [GitHub Releases](https://github.com/ruoyuguan/academic-latex-toolkit/releases) 下载独立模板包，或在本地运行打包脚本生成全部 5 套 `.zip` 到 `dist/`：
   ```bash
   ./scripts/build-overleaf-zips.sh
   ```
   - `dist/HUST-NGL-ISRA2026-Poster-Template-Overleaf.zip`
   - `dist/HUST-NGL-GroupMeeting-Beamer-Template-Overleaf.zip`
   - `dist/HUST-NGL-Recommendation-Letter-Template-Overleaf.zip`
   - `dist/HUST-NGL-CoursePaper-Template-Overleaf.zip`
   - `dist/HUST-NGL-Homework-Template-Overleaf.zip`
2. **上传项目**：在 Overleaf 中选择 **New Project → Upload Project**，上传对应的单个 `.zip` 文件。
3. **切换编译器（必做）**：打开左上角 **Menu → Compiler**，选择 **`XeLaTeX`**。
4. **修改内容**：在各模板 `main.tex` 顶部的元数据配置区修改信息，详细选项请参阅对应子目录内的 `README.md`。

### Option B: Local Compilation / 本地编译（TeX Live 2023+ / MacTeX）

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

非华中科技大学用户只需替换对应徽标并修改元信息，即可直接用于任意高校或科研机构：
- **Poster** ([`poster-a0-three-column/`](poster-a0-three-column/))：替换 `logos/` 下的 4 枚徽标（或在 `personal-poster.sty` 中调整页眉排布）并修改 `\institute{...}`。
- **Beamer** ([`beamer-group-meeting/`](beamer-group-meeting/))：不含单位图片，直接修改 `main.tex` 中的 `\institute{...}` 即可。
- **Recommendation Letter** ([`recommendation-letter/`](recommendation-letter/))：替换 `logos/hust-logo.jpg` 为本校横幅校徽并修改 `\letterfooter{...}` 与落款单位。
- **Course Paper** ([`course-paper/`](course-paper/))：替换 `logos/hust-wordmark.png`（或将 `\paperlogo{}` 留空）并修改 `\paperunivsubtitle{...}`。
- **Course Homework** ([`course-homework/`](course-homework/))：替换 `logos/hust-logo.png`（或将 `\hwlogo{}` 留空）并修改 `\hwcourse{...}`。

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
