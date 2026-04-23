# HRBEU 学位论文模板

基于 HRBEUthesis 整理出的干净 LaTeX 模板，适用于哈尔滨工程大学本/硕/博学位论文。

## 目录结构

```
HRBEUthesis-template/
├── main.tex                  # 主入口，控制学位类型与章节装配
├── latexmkrc                 # latexmk 配置（XeLaTeX）
├── Makefile                  # make 编译脚本
├── gbt7714-numerical.bst     # 国标 GB/T 7714 参考文献样式
├── gb_452_UTF8.cap/.cpx      # CJK caption 本地化
├── setup/                    # 格式核心（字体、字号、版式、定理、目录、页眉等）
│   ├── type.tex
│   ├── package.tex
│   ├── Definition.tex
│   ├── format.tex
│   └── figtab.tex
├── preface/
│   └── cover.tex             # 封面、中英文摘要、关键词、符号表
├── body/
│   ├── chapter1.tex          # 绪论
│   ├── chapter2.tex          # 相关理论基础
│   ├── chapter3.tex          # 方法与模型
│   ├── chapter4.tex          # 实验与结果分析
│   ├── chapter5.tex          # 应用验证
│   └── conclusion.tex        # 结论与展望
├── appendix/
│   ├── publications.tex      # 攻读学位期间发表的论文与科研成果
│   └── acknowledgements.tex  # 致谢
├── reference/
│   └── reference.bib         # 参考文献数据库
└── figures/                  # 图片目录（请自行放置图片）
```

## 使用方法

1. 打开 `main.tex`，选择学位类型（博士/硕士/学士），三者取其一：
   ```latex
   % \def\xuewei{Doctor}
   \def\xuewei{Master}
   % \def\xuewei{Bachelor}
   ```
2. 填写 `main.tex` 顶部的学号 `\def\xuehao{...}` 和学科 `\def\xueke{...}`。
3. 编辑 `preface/cover.tex`，填写题目、作者、导师、摘要、关键词与符号表。
4. 在 `body/` 下修改 5 个正文章节与 `conclusion.tex`。
5. 在 `reference/reference.bib` 中添加参考文献。
6. 编译：

   ```bash
   make            # 完整四次编译（xelatex -> bibtex -> xelatex -> xelatex）
   make clean      # 清理中间文件
   ```

   或使用 latexmk：

   ```bash
   latexmk main.tex
   ```

## 依赖

- XeLaTeX（推荐 TeX Live 2021 或更新版本）
- 中文字体：SimSun、SimHei、KaiTi、FangSong（Windows 自带），
  或 Noto Serif/Sans CJK SC（Linux/WSL 回退）
- 英文字体：Times New Roman

`setup/Definition.tex` 会自动在 Windows 字体、WSL 挂载字体与 Noto CJK 之间回退，
通常无需手动干预。

## 学校规范提示

- 本模板页面参数、字体字号、标题样式参考《研究生学位论文撰写规范》与 Word 官方模板，
  但具体年份的规范可能有调整，正式提交前请与学校最新要求核对。
- 如学校要求使用官方 `fengmian.pdf` 封面，请参考 `preface/cover.tex` 末尾的注释，
  将 `\makecover` 改为 `\includepdf` 方式。
