# HUST / NGL Three-Column A0 Conference Poster Template (Overleaf)

华中科技大学物理学院 / 国家精密重力测量科学中心 / 天文学系三栏竖版 A0 学术会议海报模板（由关若禹 / Ruo-Yu Guan 基于 ISRA 2026 定稿版式设计整理，已适配自部署 Overleaf Templates 模块）。

- **Author / Maintainer**：Ruo-Yu Guan (关若禹)
- **Repository**：https://github.com/ruoyuguan/academic-latex-toolkit
- **Copyright**：Copyright © 2026 Ruo-Yu Guan (关若禹)（模板主体采用 MIT 协议；详见 `LICENSE.md`）

## Quick Start on Overleaf（Overleaf 使用步骤）

1. **切换编译器（必做）**：打开左上角 **Menu → Compiler**，将编译器设为 **XeLaTeX**（Overleaf 推荐，峰值内存仅约 290 MB、编译最快）；本地或内存 ≥ 2 GB 的环境也可使用 **LuaLaTeX**。**不要使用 pdfLaTeX**。
2. **修改海报元信息**：在 `main.tex` 顶部的 `Poster Metadata` 区域修改标题、中英文作者、单位、会议页脚、邮箱、PDF 元数据以及右下角论文二维码/DOI（如暂不需要二维码，将 `\paperqrurl` 设为空 `{}` 即可自动隐藏）。
3. **替换图表与文献**：
   - 将你的矢量图（推荐 `.pdf`）或高分辨率 `.png` 上传到 `figures/` 目录，在 `main.tex` 中取消注释对应的 `\includegraphics` 并删除占位符宏（`\posterfigurebox` / `\posterschematicbox`）。
   - 将 `references.bib` 中的示例条目替换为实际参考文献（直接粘贴 ADS 导出的 BibTeX 即可，模板已内置 `aas_macros.sty` 支持 `\apj`、`\prd`、`\mnras`、`\aap`、`\prl` 等缩写）。

## Minimal File Structure（文件清单）

| File | Purpose |
| --- | --- |
| `main.tex` | 海报主文件（A0 竖版 `841 × 1189 mm`，等宽三栏布局） |
| `personal-poster.sty` | 统一样式配置：字体、配色、2×2 校院徽页眉、列表/图注样式及占位框宏 |
| `beamerthemegemini.sty` | Gemini Beamer 主题（已适配 TeX Live / Overleaf 字体文件名查找与自动回退） |
| `beamercolorthememsu.sty` | 配色主题（深海蓝 `#00274C` 主色调 + 白底正文） |
| `aas_macros.sty` | AAS/ADS 期刊缩写宏定义 |
| `aasposter.bst` | 海报精简版 AAS 作者-年份参考文献样式（超过 2 位作者自动缩写为 `et al.`，作者名附 DOI 链接，紧凑显示 arXiv 号） |
| `references.bib` | 示例 BibTeX 文献库 |
| `logos/` | 页眉四角准备好的徽标：`hust-logo.png`、`ngl-logo.png`、`physics-logo.png`、`astro-logo.pdf` |
| `LICENSE.md` | 版权与许可声明（含模板作者版权及上游第三方声明） |

## Notes for Self-Hosted Overleaf（自部署 Overleaf 说明）

- **编译器选择**：自部署 Overleaf 强烈建议使用 **XeLaTeX**（与 LuaLaTeX 排版完全一致，但内存占用仅约 1/5，避免在 1 GB 限制的编译容器中被 OOM 终止）。
- **字体**：优先按文件名逐一检测并加载 TeX Live 内置的 `Raleway`（标题）、`Lato`（正文）、`STIX Two Math`（公式）与 `Fandol`（作者中文名）；若服务器缺少部分字重或字体，模板会自动平滑回退而不会报错。
- **中文支持**：`personal-poster.sty` 默认加载 `ctex`（`fontset=fandol`，无需 Windows 专有字体）以支持页眉中文姓名。如果服务器未安装中文宏包且海报为纯英文，可在 `personal-poster.sty` 中注释掉 `\RequirePackage[...]{ctex}` 并去掉 `\CJKfamily{\CJKsfdefault}`。
- **引用样式**：使用 `\citep{key}` 生成括号作者-年份引用，`\citet{key}` 生成行内作者引用；不需要手动编辑 `.bbl`。
- **打印检查**：印刷前建议导出完整矢量 PDF，检查是否有文字溢出、公式越界或图内字号过小（建议导出图内标注字号不小于 18–20 pt）。

## Copyright & Attribution

- **Template Copyright**：Copyright © 2026 **Ruo-Yu Guan (关若禹)**（MIT License，详见 `LICENSE.md`）。
- **Upstream Theme**：底层 Beamer 主题基于 Anish Athalye 的开源 [Gemini](https://github.com/anishathalye/gemini) 主题（MIT License，原声明保留在 `LICENSE.md`）。
- **Bibliography & Logos**：`aas_macros.sty` 与 `aasposter.bst`（改编自 `aasjournal.bst`）保留其原有上游声明；`logos/` 中的校院徽归属华中科技大学及对应院系/实验室（不纳入 MIT 开源协议），其他单位用户可直接替换 `logos/` 中的徽标文件。
