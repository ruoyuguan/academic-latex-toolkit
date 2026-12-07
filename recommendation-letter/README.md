# 华中科技大学物理学院 官方信头学术推荐信模板（Overleaf · 中英双模式）

华中科技大学物理学院（School of Physics, HUST）官方信头学术推荐信模板。支持 **中英文一键切换**、**居中官方横幅校徽信头与对称页脚**、**华科蓝双线分隔**、**可选电子签名图片预留位**，已剔除所有专有商业字体与无关草稿，整包仅约 **204 KB**，专为自部署 Overleaf 与本地 XeLaTeX 编译优化。

- **Author / Maintainer**：Ruo-Yu Guan (关若禹)
- **Repository**：https://github.com/ruoyuguan/academic-latex-toolkit
- **Copyright**：Copyright © 2026 Ruo-Yu Guan (关若禹)（模板主体采用 MIT 协议；详见 `LICENSE.md`）

---

## 1. Overleaf 快速上手（必读）

1. **确认编译器为 `XeLaTeX`（必做）**：
   - 打开左上角 **Menu → Compiler**，选择 **`XeLaTeX`**（推荐，峰值内存约 200 MB、单遍编译不到 1 秒）；亦兼容 `LuaLaTeX`，**不要使用 `pdfLaTeX`**。
2. **选择中文或英文模式**（位于 `main.tex` 第 1 节，仅需切换 1 行注释）：
   - **中文推荐信（默认）**：保留 `\letterlangzh`（适合国内暑期学校、升学、基金/项目推荐；自动采用顶格称呼、段首缩进两字符、1.42 倍行距与右对齐传统落款）。
   - **英文推荐信**：注释 `\letterlangzh`，取消注释 `\letterlangen`（适合海外博士/博后/国际暑校申请；自动切换标准欧美信函块状段落、无首行缩进、`Re:` 主题行与左对齐 `Sincerely,` 签名区）。
3. **修改信头、推荐人信息与正文**：
   - 在 `main.tex` 第 2 节集中修改推荐人姓名、职称、院系、邮箱、可选电话/个人主页及日期；
   - 将第 3 节中带方括号 `【...】` 或 `[...]` 的占位文本替换为实际推荐内容（定稿后可直接删除未使用的另一语言分支）。

---

## 2. 常用个性化定制

### 2.1 信头样式（居中官方横幅校徽 vs. 可选双栏信头）
- **默认**：顶部居中展示华中科技大学官方横幅校徽（`7.8 cm`）+ 精确 `1.8 pt` 间距华科蓝双色分隔线，与底部居中的通讯地址/网址页脚对称，简洁庄重、无多余文字；
- **可选附加院系栏**：如需在信头右侧额外展示自定义文字，只需在 `main.tex` 中填入 `\letterheadunit{...}`，信头会自动切换为「左校徽 + 右文字」双栏排版；
- **隐藏底部页脚地址栏**：将 `\letterfooter{...}` 设为空 `\letterfooter{}` 即可。

### 2.2 电子签名与手写签名预留位
- **纸质打印 / 后续 PDF 电子手签（默认）**：保持 `\lettersignature{}` 为空，模板会在落款姓名上方自动预留约 `1.2 cm` 的空白签名区。
- **直接嵌入电子签名图片**：将白底或透明底的签名图片（如 `signature.png`）上传至 Overleaf 项目根目录，修改为：
  ```latex
  \lettersignature{signature.png}
  \lettersignatureheight{1.5cm} % 可按签名图片比例微调高度
  ```

### 2.3 单页与多页页码处理
- **1 页推荐信（常规）**：自动隐藏页码，版面干净正式；
- **超过 1 页的推荐信**：从第 2 页起自动在页脚居中显示 `第 2 页`（中文模式）或 `Page 2`（英文模式），无需手动设置。

---

## 3. 最小文件清单

| 文件 | 用途 |
| --- | --- |
| `main.tex` | 推荐信主文件（含中英文一键开关、元数据配置区与两套完整 4 段式占位正文） |
| `hust-letter.sty` | 统一样式封装：Fandol 开源中文 + TeX Gyre Termes 衬线字体逐文件检测、HUST 官方信头与双线、中英差异化排版、电子签名槽与智能分页页脚 |
| `logos/hust-logo.jpg` | 优化后的华中科技大学官方横幅校徽（sRGB、1800×422 px，打印精度 >550 DPI，约 205 KB） |
| `README.md` | 本使用说明 |
| `LICENSE.md` | 模板作者版权声明与校徽归属说明 |

---

## 4. 自部署 Overleaf 兼容性说明

- **零商业字体依赖**：彻底移除了旧版中 44.8 MB 专有 Adobe 字体，改用 TeX Live 标准开源 `Fandol`（中文）与 `TeX Gyre Termes`（英文衬线，逐文件检测并在缺失时自动回退），在任何 Linux Overleaf 服务器上均可开箱编译。
- **无青色超链接框**：已配置 `hyperref` 的 `hidelinks`，电子版 PDF 中邮箱与网址可直接点击，打印时无刺眼的默认青色边框。

---

## 5. Copyright & Attribution

- **Template Copyright**：Copyright © 2026 **Ruo-Yu Guan (关若禹)**（MIT License，详见 `LICENSE.md`）。
- **Institutional Emblem**：`logos/hust-logo.jpg` 归属华中科技大学（Huazhong University of Science and Technology），仅供校内师生学术与公务用途，不纳入开源协议；其他单位用户可直接替换为本校横幅校徽并修改页脚地址。
