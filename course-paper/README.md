# 华中科技大学 课程论文与英文研究报告 LaTeX 模板（Overleaf · 双模式）

华中科技大学物理学院 / 国家精密重力测量科学中心通用课程论文与英文研究报告 LaTeX 模板（由关若禹 / Ruo-Yu Guan 基于华中科技大学研究生《数字信号处理》课程论文定稿版式整理封装，已适配自部署 Overleaf Templates 模块）。

- **Author / Maintainer**：Ruo-Yu Guan (关若禹)
- **Repository**：https://github.com/ruoyuguan/academic-latex-toolkit
- **Copyright**：Copyright © 2026 Ruo-Yu Guan (关若禹)（模板主体采用 MIT 协议；详见 `LICENSE.md`）

---

## 1. Overleaf 快速上手（必读）

1. **确认编译器为 `XeLaTeX`（必做）**：
   - 打开左上角 **Menu → Compiler**，选择 **`XeLaTeX`**（推荐，峰值内存约 210 MB、编译速度快，避免自部署 Overleaf 1 GB 容器 OOM）；亦兼容 `LuaLaTeX`，**不要使用 `pdfLaTeX`**。
2. **选择封面与语言模式**（位于 `main.tex` 第 1 节，仅需切换 1 行注释）：
   - **模式 A — 华科课程论文封面（默认 `\paperstylezh`）**：含「華中科技大學」书法校名、`《课程名称》课程论文`、题目、学号、姓名（可选邮箱/ORCID 脚注）、专业、指导教师、院（系、所）与日期；双语标题 `摘 要 Abstract`、`目录 Content`、`参考文献 References`。
   - **模式 B — 华科中文封面 + 英文正文（常见于全英文撰写的专业课程论文）**：保持 `\paperstylezh` 不变，取消注释 `\paperenglishcaptions` 即可自动将图题、表题切换为 `Fig. 1:` / `Table 1:`。
   - **模式 C — 英文研究/课程报告封面（`\paperstyleen`）**：注释 `\paperstylezh`、取消注释 `\paperstyleen`，自动切换为「華中科技大學 + HUAZHONG UNIVERSITY OF SCIENCE AND TECHNOLOGY」英文报告封面（居中英文标题 + `Name / Major` + 英文日期），摘要、目录、图/表题与参考文献标题同步切换为纯英文。
3. **填写封面元信息与正文**：
   - 在 `main.tex` 第 2 节集中修改课程名称、题目、学号、姓名、专业、导师、院系与日期；
   - 将图片上传至 `figures/` 目录，在 `main.tex` 中取消注释 `\includegraphics` 并删除 `\paperfigurebox` 占位框；
   - 在 `references.bib` 中替换为自己的 BibTeX 参考文献（已内置 `aas_macros.sty`，可直接粘贴 NASA ADS 导出的文献记录）。

---

## 2. 常用定制选项

- **隐藏封面邮箱/ORCID 脚注**：将 `\studentnote{}` 留空即可自动隐藏姓名右上角的脚注编号与页底脚注。
- **修改中文封面题目标签**：默认显示 `论文题目：`，工科或课程设计类作业可在 `main.tex` 第 2 节改为 `\papertopiclabel{设计题目：}`，或将 `\papertype{课程论文}` 改为 `\papertype{课程报告}` / `\papertype{课程设计}`。
- **英文报告封面附加行**：在 `\paperstyleen` 模式下，`\papercourse{}`、`\paperadvisor{}`、`\studentdept{}` 默认留空以保持极简两行封面（`Name / Major`）；按需填入内容后会自动新增对应行。
- **参考文献排序方式**：默认 `\bibliographystyle{unsrtnat}`（按正文出现顺序数字编号 `[1, 2]`）；如需按作者姓氏字母排序，可在 `main.tex` 顶部改为 `plainnat` 或 `abbrvnat`。
- **超链接与页码**：已启用 `hyperref` 的 `hidelinks`，点击目录、图表引用与公式号可无缝跳转且打印无红/绿/青色方框；封面无页码，正文（自摘要页起）采用居中阿拉伯数字页码。

---

## 3. 最小文件清单

| 文件 | 用途 |
| --- | --- |
| `main.tex` | 课程论文主文件（含双模式开关、元数据配置区与完整 5 节占位骨架） |
| `hust-coursepaper.sty` | 统一样式封装：Fandol 开源中文 + TeX Gyre Termes 逐文件检测回退、双模式封面、居中目录点线、`hidelinks`、三线表/公式/物理单位支持与 `\paperfigurebox` 占位宏 |
| `aas_macros.sty` | AAS/ADS 期刊缩写宏定义（支持 `\apj`、`\prd`、`\prl`、`\mnras`、`\aap` 等） |
| `references.bib` | 4 条公开信号处理与物理示例 BibTeX 文献 |
| `logos/hust-wordmark.png` | 轻量化高清透明底华中科技大学书法校名（2000×401 px，约 80 KB） |
| `README.md` | 本使用说明 |
| `LICENSE.md` | 版权声明、第三方宏包声明与校名徽标归属说明 |

---

## 4. 自部署 Overleaf 兼容性说明

- **零 Windows 专有字体依赖**：移除了旧稿对 `Times New Roman` 与 `DengXian` 的依赖，统一采用 TeX Live 标准开源 `Fandol`（中文）与 `TeX Gyre Termes`（英文衬线，逐文件检测并在缺失字重时自动回退），在任何 Linux Overleaf 容器中均可零报错编译。
- **其他高校适配**：非华中科技大学用户只需替换 `logos/hust-wordmark.png` 并修改 `\paperunivsubtitle{...}`（或留空隐藏）即可快速适配本校课程论文。

---

## 5. Copyright & Attribution

- **Template Copyright**：Copyright © 2026 **Ruo-Yu Guan (关若禹)**（MIT License，详见 `LICENSE.md`）。
- **Third-Party & Institutional Notices**：`aas_macros.sty` 保留其原有上游声明；`logos/hust-wordmark.png` 归属华中科技大学（Huazhong University of Science and Technology），仅供校内师生学术使用，不纳入开源协议。
