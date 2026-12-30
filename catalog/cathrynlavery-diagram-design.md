# cathrynlavery/diagram-design

- **ID**：`cathrynlavery-diagram-design`
- **来源**：https://github.com/cathrynlavery/diagram-design
- **作者**：Cathryn Lavery（LittleMight）
- **许可**：MIT
- **版本**：2.6.298（插件 manifest，2026-12-30；SKILL.md metadata 2.6）
- **录入日期**：2026-12-30
- **状态**：已收录，未安装
- **分桶**：shared
- **本地 clone 路径**：`vendored/cathrynlavery-diagram-design`（sparse + blobless，仅检出 `skills/`、`commands/`、插件 manifest）

## 解决什么问题

「Editorial diagrams your designer won't hate」——一个 agent skill，把架构图、流程图、时序图、ER 图、时间线、泳道图、组织架构、甘特图、Wardley map、桑基图、热力图等 54 种图表画成**单个自包含 HTML + SVG** 文件，带统一编辑风设计系统，拒绝 Mermaid 默认观感。可按项目品牌（配色/字体）做 onboarding，并支持从 draw.io / Mermaid / Excalidraw / PlantUML 导入重绘、导出 SVG/PNG/PDF。

## 安装

```bash
# 任意 Agent Skills 宿主（Cursor、Claude Code、Codex、Copilot、Gemini CLI 等）
npx skills add cathrynlavery/diagram-design

# Claude Code 插件（带 slash commands 与自动更新）
/plugin marketplace add cathrynlavery/diagram-design
/plugin install diagram-design@diagram-design
```

## 关键入口

- 自然语言触发：`Make me an architecture diagram of my app...` / `Onboard diagram-design to https://yoursite.com`
- `/doctor`、`/profile`、`/export-diagram`：环境检查、品牌 profile、导出
- `/import-drawio`、`/import-mermaid`、`/import-excalidraw`、`/import-plantuml`：导入既有图并重绘
- skill 内置脚本（`skills/diagram-design/scripts/`）：`self_check.py`、`verify_geometry.py`、`export_svg.py`、`export_png.py`、`export_pdf.py`、`drawio_extract.py`、`mermaid_extract.py`、`excalidraw_extract.py`、`plantuml_extract.py`、`mcp_server.py` 等 12 个 helper

## 结构要点

```text
skills/diagram-design/     唯一 skill：SKILL.md + references/（类型与语义模式）+ assets/ + scripts/
commands/                  doctor / profile / export-diagram / import-* 等 slash commands
.claude-plugin/ .codex-plugin/ .factory-plugin/ .qoder-plugin/ .agents/   多宿主插件 manifest
docs/ assets/ prompts/ ci/ 文档、展示图与仓库内校验脚本
```

- 语义模式（semantic patterns）描述行为，类型参考（type references）描述布局；首次在项目内使用前有 style-guide gate，要求先定制品牌风格。
- 项目内用 `.diagram-design` 标记解析 profile；脚本区分「随 skill 安装的 12 个 helper」与「仅仓库 checkout 才有的 verify-*/lint-*/build-* 工具」。
- 插件版本由合并后的 Auto Version Bump workflow 自动递增。

## 备注

- 依赖 Python（skill 内 helper 脚本）用于几何校验与导出；纯 HTML/SVG 产出本身无运行时依赖。
- 检出 commit `53c3158`（2026-12-30）；上游更新按默认分支重新拉取即可。
- 官方构建仅来自本仓库；同名其他 marketplace 列表为非官方副本。
