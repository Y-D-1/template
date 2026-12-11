# ECNU-notes 笔记模板

鱼栋一的课程笔记与习题集共用这份 LaTeX 文档类，版式取自《泛函分析》笔记，定义、定理、命题与习题沿用打印版的配色

[下载完整模板](https://github.com/Y-D-1/template/archive/refs/heads/main.zip) · [预览示例 PDF](./template-ecnu-classnotes-showcase.pdf) · [阅读课程笔记](https://y-d-1.github.io/notes/)

## 开始写笔记

解压后，打开 `template-ecnu-classnotes-showcase.tex`，修改标题、署名与正文.在装有中文版式支持的 TeX Live 或 MacTeX 环境中，进入模板目录运行

```sh
latexmk -xelatex template-ecnu-classnotes-showcase.tex
```

在 Overleaf 中可以直接上传 ZIP，选择 **XeLaTeX**，并将示例 `.tex` 设为主文件

## 排版约定

- `\documentclass[oneside]{ECNU-notes}` 使用课程笔记的普通封面，加上 `cover` 选项可切换到彩色封面
- `\dfn{标题}{正文}`、`\thm{标题}{正文}`、`\mprop{标题}{正文}` 与 `\ex{标题}{正文}` 分别排印定义、定理、命题与习题，`\pf{证明}{正文}` 接在相应条目后面
- 正文与 PDF 书签中的中文句号自动排成半角点 `.`
- 微分写作 `\dd x`，自然常数与虚数单位写作 `\mathrm{e}`、`\mathrm{i}`，Fourier 变换写作 `\widehat{f}` 或 `\wh{f}`
- 正文页眉默认使用随模板附带的华东师范大学校徽 `shared-assets/badge-ecnu.pdf`

旧稿若用 `\ref` 引用习题的自动标签，请将标签改为现在的“章.题号”格式，例如第 1 章第 2 题写作 `\ref{ex:1.2}`

模板设计参考 [SeniorMars 的 LaTeX 模板](https://github.com/SeniorMars/dotfiles/tree/main/latex_template)，感谢 Copilot 的协助
