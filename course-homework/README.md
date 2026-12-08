# 华中科技大学 课程作业 LaTeX 模板（HUST Assignment Template · Overleaf）

华中科技大学物理学院 / 国家精密重力测量科学中心日常课程作业与习题解答通用 LaTeX 模板（基于 Overleaf 开源模板 **HKUST Assignment Template** by Yu Bo Zhao 按 **LPPL 1.3c** 协议进行华科本土化、`XeLaTeX`/中文兼容与模块化封装重构）。

- **Upstream Template**：*HKUST Assignment Template* by **Yu Bo Zhao**（Overleaf，LPPL 1.3c）
- **HUST Adaptation & Maintainer**：Ruo-Yu Guan (关若禹)
- **Repository**：https://github.com/ruoyuguan/academic-latex-toolkit
- **License**：LaTeX Project Public License 1.3c（**LPPL 1.3c**，详见 `LICENSE.md`）

---

## 1. Overleaf 快速上手（必读）

1. **确认编译器为 `XeLaTeX`（必做）**：
   - 打开左上角 **Menu → Compiler**，选择 **`XeLaTeX`**（推荐，低内存且原生支持 `ctex` 中文与 `unicode-math`）；**不要使用 `pdfLaTeX`**。
2. **填写课程与个人信息**：
   - 在 `main.tex` 第 2 节集中修改 `\hwcourse`（课程名）、`\hwstudentid`（学号）、`\hwstudentname`（姓名）、`\hwtitle` / `\hwsubtitle`（作业标题/编号）与 `\hwdate`（日期）；
   - 页眉会自动显示「左侧课程名 + 右侧学号姓名」，封面自动显示华中科技大学官方蓝徽横幅且不占页码。
3. **撰写题目与解答**：
   - 使用 `\begin{Problem} ... \end{Problem}`（灰底黑框题干，支持可选题名如 `\begin{Problem}[量纲分析]`）与 `\begin{Solution} ... \end{Solution}` 撰写每一道题；
   - 支持 `a) b) c)` 小问列表、`amsmath`/`unicode-math` 公式推导、`siunitx` 物理单位、`listings` 代码块、`booktabs` 三线表、`\hwfigurebox` 插图占位框以及 `natbib` + `aas_macros` 参考文献（若本次作业无需参考文献，直接注释文末两行 `\bibliographystyle` / `\bibliography` 即可）。

---

## 2. 常用定制开关

- **中英文标签一键切换**（位于 `main.tex` 第 1 节）：
  - **默认 `\hwstyleen`**：封面显示 `Assignment / Homework 1`，题框与解答显示 `Problem 1` / `Solution.`（正文仍可自由使用中文、英文或中英混排）；
  - **切换 `\hwstylezh`**：封面自动切换为 `课程作业 / 第 1 次作业`，题框与解答切换为 `题目 1` / `解：`。
- **页脚显示总页数**：取消注释 `\hwshowtotalpages` 即可将页脚页码从 `1` 改为 `1 / N`。
- **替换或隐藏校徽**：非华科用户可直接替换 `logos/hust-logo.png`，或设置 `\hwlogo{}` 隐藏封面校徽。

---

## 3. 最小文件清单

| 文件 | 用途 |
| --- | --- |
| `main.tex` | 作业主文件（含开关、元数据区及 3 道覆盖推导/代码/插图/三线表/证明的占位示例题） |
| `hust-homework.sty` | 统一样式封装：`ctex`（`fontset=fandol`）+ `unicode-math`（`Latin Modern Math`）、灰底黑框 `Problem`、`Solution`、代码高亮、页眉页脚与封面 |
| `aas_macros.sty` | AAS/ADS 期刊缩写宏定义（支持 `\apj`、`\prd`、`\prl` 等） |
| `references.bib` | 示例 BibTeX 文献库 |
| `logos/hust-logo.png` | 高清透明底华中科技大学横幅校徽（4000×938 px，约 267 KB） |
| `README.md` | 本使用说明 |
| `LICENSE.md` | LPPL 1.3c 许可声明、原作者归属及校徽版权说明 |

---

## 4. License & Attribution

- 本模板改编自 Overleaf 上由 **Yu Bo Zhao** 创作的 *HKUST Assignment Template*（**LPPL 1.3c**），由 **Ruo-Yu Guan (关若禹)** 完成华科本土化、`XeLaTeX`/中文开源字体适配、历史宏包冲突清理与样式封装，继续按 **LPPL 1.3c** 协议发布（详见 `LICENSE.md`）。
- `logos/hust-logo.png` 归属华中科技大学（Huazhong University of Science and Technology），仅供校内师生学术使用，不纳入 LPPL 协议。
