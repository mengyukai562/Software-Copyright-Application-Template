# 计算机软件著作权登记申请 LaTeX 模板

本项目提供用于计算机软件著作权登记申请材料编写的三套独立 LaTeX 模板，分别对应登记材料中常见的文档类型。模板基于 `ctexart`、`xeCJK` 等中文排版组件，已配置 A4 页面、跨平台中英文字体、页眉页脚、封面、修订记录、目录和正文结构。

## 模板说明

仓库根目录包含三份独立模板目录，各自拥有完整的入口文件、样式配置、章节文件与图片目录：

- `AppReport_SJSM/`：软件**设计说明**模板（`\DocType` 默认为 `设计说明`）
- `AppReport_SYSM/`：软件**使用说明**模板（`\DocType` 默认为 `使用说明`）
- `AppReport_QTZM/`：**其他相关证明文件**模板（`\DocType` 默认为 `其他相关证明文件`）

每个模板目录内包含以下文件：

- `main.tex`：文档编译入口，集中定义软件名称、文档类型、版本、作者和日期等全局信息。
- `config.sty`：LaTeX 样式配置，包含跨平台字体自动适配、页面边距、标题格式、表格、图片、页眉页脚等格式设置。
- `chapter/index.tex`：封面信息表、修订记录和目录。
- `chapter/mainbody.tex`：正文模板，包含申请流程说明（提交前需删除）以及软件简介、产品概述、开发说明、测试说明和总结规划。
- `figures/`：图片资源目录。
- `main.pdf`：当前示例编译生成的 PDF 文档。

## 目录结构

```text
.
├── AppReport_SJSM/          # 设计说明模板
│   ├── main.tex
│   ├── config.sty
│   ├── main.pdf
│   ├── chapter/
│   │   ├── index.tex
│   │   └── mainbody.tex
│   └── figures/
│       ├── PeppersRGB.bmp
│       └── screenshot001.png
├── AppReport_SYSM/          # 使用说明模板
│   └── ...                  # 结构同 AppReport_SJSM/
├── AppReport_QTZM/          # 其他相关证明文件模板
│   └── ...                  # 结构同 AppReport_SJSM/
├── refpdf/                  # 参考资料目录
│   └── word-edition/
│       └── xxxxxx系统-代码.docx
├── clean.sh                 # 递归清理 LaTeX 编译中间文件脚本
└── README.md
```

## 环境要求

建议使用支持 **XeLaTeX** 的 LaTeX 发行版：

- **macOS**：MacTeX（推荐，需使用 `xelatex` 编译）
- **Windows**：TeX Live 或 MiKTeX
- **Linux**：TeX Live

### 跨平台字体支持

`config.sty` 已内置平台检测，无需手动修改即可在不同系统上直接编译：

- **Windows**：使用 `SimSun`（宋体）、`SimHei`（黑体）与 `Times New Roman`
- **macOS**：自动使用系统内置的 `Songti SC`（宋体）、`Heiti SC`（黑体）与 `Times New Roman`
- **Linux / 其他环境**：自动回退至 TeX Live 内置的 `FandolSong` 与 `FandolHei` 字体

## 快速开始

以设计说明模板 `AppReport_SJSM` 为例（`AppReport_SYSM` 与 `AppReport_QTZM` 用法完全相同）：

1. 进入对应模板目录并编辑 `main.tex` 中的全局信息：

   ```tex
   \newcommand{\SoftwareName}{XXXXXXXX软件} % 填软件名称
   \newcommand{\DocType}{设计说明}          % 区分设计说明、使用说明或其他相关证明文件
   \newcommand{\Version}{V1.0}              % 版本号
   \newcommand{\Authors}{XXXX}              % 作者姓名
   \newcommand{\CreatDate}{\today}          % 文档创建时间
   \newcommand{\UpdateDate}{\today}         % 文档更新时间
   ```

2. 在 `chapter/mainbody.tex` 中填写正文内容（注意：**第 1 节“申请流程”仅供流程参考，生成最终提交材料前请删除**）。

3. 在模板目录中使用 XeLaTeX 连续编译两次（确保目录、总页数 `LastPage` 和书签引用正确生成）：

   ```bash
   cd AppReport_SJSM
   xelatex main.tex
   xelatex main.tex
   ```

   也可以一次性批量编译全部三套模板：

   ```bash
   for dir in AppReport_SJSM AppReport_SYSM AppReport_QTZM; do
     (cd "$dir" && xelatex main.tex && xelatex main.tex)
   done
   ```

4. 编译完成后查看对应目录下的 `main.pdf`。

## 清理编译文件

macOS / Linux 环境下可在仓库根目录运行：

```bash
./clean.sh
```

该脚本会递归删除各子目录下生成的 `.aux`、`.log`、`.toc`、`.out`、`.lof`、`.lot`、`.bak`、`.gz`（含 `.synctex.gz`）、`.fdb_latexmk`、`.fls` 等 LaTeX 编译中间文件，同时保留源码与 `main.pdf`。

## 编辑说明

- 修改文档基本信息时，优先编辑对应模板下的 `main.tex`。
- 修改封面、修订记录或目录前置页时，编辑 `chapter/index.tex`。
- 修改正文内容时，编辑 `chapter/mainbody.tex`。
- 添加图片时，将图片放入对应模板的 `figures/` 目录，并在正文中通过 `\includegraphics` 引用。
- 除非需要调整整体版式，不建议修改 `config.sty`（若修改版式，注意三套模板各自包含一份 `config.sty`）。

## 文档章节

当前 `chapter/mainbody.tex` 包含以下章节框架：

1. 申请流程（仅供流程介绍，最终提交材料时需移除）
2. 软件简介（编写目的、使用对象、使用范围）
3. 产品概述（产品框架、系统架构、模块描述）
4. 软件开发说明（软件界面、交互说明、对外接口、数据说明、函数实现、用户操作接口）
5. 软件测试说明（手动测试说明、边界测试说明）
6. 软件总结与未来设计目标

可根据软件著作权登记申请材料要求继续补充各小节内容、插图、表格和引用。

## 注意事项

- 本模板仅提供排版和章节结构参考，最终材料格式应以实际登记申请要求为准。
- 提交前建议检查软件名称、版本号、作者、修订记录、正文截图与页码是否一致，并确认已删除正文第 1 节的申请流程说明。
