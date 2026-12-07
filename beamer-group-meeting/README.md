# HUST / NGL Group Meeting Beamer Template (Overleaf & pympress)

华中科技大学物理学院 / 国家精密重力测量科学中心（Prof. Yan Wang's Group）科研进展与课题调研通用组会 Beamer 演示模板。采用经典的 `Copenhagen` 主题（深蓝/深红/深绿圆角白字标题块 + Palatino 正文 + Euler 数学字体 + Fandol 中文），支持 **16:9 / 4:3 画幅一键切换**、**`pympress` 一键双屏演讲者模式**、**右下角 `当前页/总页数` 页码**、**Backup 附录独立编号**及 **ADS 文献直连**。

- **Author / Maintainer**：Ruo-Yu Guan (关若禹)
- **Repository**：https://github.com/ruoyuguan/academic-latex-toolkit
- **Copyright**：Copyright © 2026 Ruo-Yu Guan (关若禹)（模板主体采用 MIT 协议；详见 `LICENSE.md`）

---

## 1. Overleaf 快速上手（必读）

1. **确认编译器为 `XeLaTeX`（必做）**：
   - 打开左上角 **Menu → Compiler**，选择 **`XeLaTeX`**（推荐，峰值内存仅约 210 MB、编译约 1–2 秒，避免自部署 Overleaf 1 GB 容器 OOM）。
   - 本地或大内存环境亦支持 `LuaLaTeX`；**不要使用 `pdfLaTeX`**（若误选 `pdfLaTeX`，模板会直接弹出切换提示）。
2. **修改汇报元信息**：
   - 在 `main.tex` 顶部的 `2. Presentation Metadata` 区域修改短/长标题、中英文作者（保留 `\texorpdfstring{显示内容}{ASCII}` 第二参数以免 PDF 书签乱码）、单位、邮箱、日期与 PDF 元数据。
3. **替换正文、图表与参考文献**：
   - 将图片上传至 `figures/`，在 `main.tex` 中取消注释 `\includegraphics` 并删除 `\slidefigurebox` 占位宏；
   - 在 `references.bib` 中直接粘贴 ADS 导出的 BibTeX 条目即可。

---

## 2. 画幅比例调整（16:9 / 4:3 / 16:10）

在 `main.tex` 顶部的 `\documentclass` 行即可一键调整比例，底栏作者/日期/短标题/页码均采用自适应两端对齐，无需手动改间距：

```latex
% 默认：16:9 现代宽屏（推荐，适合会议室大屏与 pympress 双屏）
\documentclass[aspectratio=169,10pt]{beamer}

% 经典 4:3 比例（与传统投影仪兼容）
% \documentclass[10pt]{beamer}

% 如需 16:10 宽屏：
% \documentclass[aspectratio=1610,10pt]{beamer}
```

> 提示：左右页边距默认设为 `6mm`（宽屏视野更舒展）；如需调整留白，可在 `group-beamer.sty` 中修改 `\setbeamersize{text margin left=6mm,text margin right=6mm}`。

---

## 3. 演讲者模式（pympress / pdfpc 双屏演示）

本模板内置双屏演讲者备注机制，方便在组会或学术会议现场配合 [`pympress`](https://github.com/Cimbali/pympress)（或 `pdfpc`）使用：

1. **一键切换开关**（位于 `main.tex` 第 1 节 `Presenter Mode Switch`）：
   - **默认状态（`% \enablepresenternotes` 保持注释）**：输出普通单屏 PDF，适合日常阅读、存档或发给老师同学。
   - **演讲模式（取消注释 `\enablepresenternotes`）**：输出双倍宽 PDF（**左侧为听众幻灯片，右侧为演讲者备注**），重新编译下载即可直接用 `pympress` 放映。
2. **编写每页备注**：
   - 在任意 `\begin{frame} ... \end{frame}` 末尾添加 `\note{...}`（支持中文、公式与分段）；
   - 分节过渡目录页支持直接传入可选参数：`\sectiontocframe[这里写这一节的口头过渡提示]`。
3. **内置兼容性修复**：
   - 模板已在 `\enablepresenternotes` 中内置修复经典的 **XeLaTeX + `pgfpages` 双屏颜色栈泄漏（块外正文变白字）Bug**，开启双屏后所有栏内正文、公式、表格与 Backup 页均正常显示黑色，无需手动添加 `\color{black}`。

---

## 4. 页码、目录、Block 样式与 Backup 附录

- **右下角页码（如 `12/25`）**：
  - 已定制 `Copenhagen` 底部双色栏：左侧黑底自动两端对齐「短作者 / 短日期」，右侧蓝底左对齐短标题、右下角显示 `当前页/总页数`（`\insertframenumber/\inserttotalframenumber`），并隐藏默认底部导航小图标。
- **Backup 附录独立编号**：
  - 致谢页使用 `\begin{frame}[plain,noframenumbering]`，隐藏页眉页脚且不占主报告总页数；
  - `\appendix` 之后的 Backup 页面由 `appendixnumberbeamer` 独立计数（如 `1/2`、`2/2`），**不会拉长主报告的总页数分母**；
  - Backup 页面外层用 `{\setbeamertemplate{headline}{} ...}` 包裹以隐藏顶部章节导航栏，画面更干净；如需全文连续编号，注释掉 `group-beamer.sty` 中的 `\RequirePackage{appendixnumberbeamer}` 即可。
- **原版 `TL;DR`、`ToC` 与三色 Block**：
  - `TL;DR` 采用简洁无框纯段落；总目录与分节高亮目录（`\sectiontocframe`）标题均为 `ToC`；
  - 严格保留 `Copenhagen` 原版配色层次：`block`（深蓝白字标题）、`alertblock`（深红白字标题）、`exampleblock`（深绿白字标题）与配套立体圆点/编号球。
- **物理单位与 ADS 参考文献**：
  - 已加载 `siunitx`（支持 `\SI{...}{...}`、`\SIrange{...}{...}{...}`），并修复 XeLaTeX + `mathpazo/eulervm` 下 `\micro`（如 `\SI{10}{\micro\hertz}`）正确显示为希腊字母 $\mu$；
  - 内置 `aas_macros.sty`（支持 `\apj`、`\prd`、`\mnras`、`\aap`、`\prl` 等）与 `aasposter.bst`（>2 位作者自动 `et al.`，作者名带 DOI 链接），正文用 `\citep{key}` 或 `\citet{key}` 引用即可。

---

## 5. 最小文件清单

| 文件 | 用途 |
| --- | --- |
| `main.tex` | 组会幻灯片主文件（含比例设置、`pympress` 开关、元数据配置区、完整科研汇报骨架与每页 `\note{...}` 示例） |
| `group-beamer.sty` | 样式封装：`Copenhagen` 主题、Palatino + Euler 字体、`Fandol` 中文、右下角页码底栏、`pympress` 双屏开关与颜色栈修复、`\sectiontocframe`、`\slidefigurebox`、`appendixnumberbeamer` |
| `aas_macros.sty` | AAS/ADS 期刊缩写宏定义 |
| `aasposter.bst` | 精简版 AAS 作者-年份参考文献样式 |
| `references.bib` | 5 条公开天体物理/引力波示例 BibTeX 记录 |
| `README.md` | 本使用说明 |
| `LICENSE.md` | 双声明版权与第三方许可文件 |

---

## 6. 自部署 Overleaf 注意事项与常见问题

- **内存与速度**：使用 **XeLaTeX** 实测峰值内存约 **210 MB**、单遍约 1.2 秒，完全适配自部署 Overleaf 编译容器。
- **中文环境**：默认使用 `ctex`（`fontset=fandol`），不依赖 Windows/macOS 系统字体；若某服务器无中文宏包且幻灯片纯英文，可在 `group-beamer.sty` 中注释掉 `\RequirePackage[...]{ctex}` 一行。
- **找不到 PDF / 报错提示 pdfLaTeX**：请在 Overleaf 左上角 **Menu → Compiler** 中将编译器切换为 **`XeLaTeX`**。

---

## 7. Copyright & Attribution

- **Template Copyright**：Copyright © 2026 **Ruo-Yu Guan (关若禹)**（MIT License，详见 `LICENSE.md`）。
- **Third-Party Notices**：`aas_macros.sty` 与 `aasposter.bst`（改编自 `aasjournal.bst`）保留其原有上游声明；其余宏包与主题均为 TeX Live 标准组件。
