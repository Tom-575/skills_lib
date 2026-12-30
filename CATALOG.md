# Skill 仓库收录索引

所有会话从这里开始。按需打开对应条目，不要一次读完。

| ID | 名称 | 用途 | 版本 | 许可 | 状态 | 详情 |
|---|---|---|---|---|---|---|
| `cursor-pstack` | pstack | Cursor 工程工作流插件，22 个 playbook + 24 条原则 | 0.15.51 | MIT | 已收录，未安装 | [catalog/cursor-pstack.md](catalog/cursor-pstack.md) |
| `mattpocock-skills` | Skills For Real Engineers | 小而可组合的工程 skill，27 个稳定 skill | v1.3 系列 | MIT | 已安装 2026-12-18（Trae 全局） | [catalog/mattpocock-skills.md](catalog/mattpocock-skills.md) |
| `addyosmani-agent-skills` | Agent Skills | 覆盖 Define→Ship 全生命周期的 26 个生产级 skill | 0.6.19 | MIT | 已安装 2026-12-07（DSH 用户级）、2026-12-18（Trae 全局） | [catalog/addyosmani-agent-skills.md](catalog/addyosmani-agent-skills.md) |
| `cli-anything` | CLI-Anything | 给专业软件生成 agent 原生 CLI 的 7 阶段生成器 + CLI-Hub 包管理器 | 跟随 main（生成器已复制） | Apache-2.0 | 已收录，生成器已收为自有 `skills/cli-anything/` | [catalog/cli-anything.md](catalog/cli-anything.md) |
| `meta-astryx` | Astryx | Meta 开源设计系统：150+ React 组件、主题与 `astryx` CLI，附 agent 插件 | 0.7.37 | MIT | 已收录，未安装 | [catalog/meta-astryx.md](catalog/meta-astryx.md) |
| `cathrynlavery-diagram-design` | Diagram Design | 把 54 种图表画成自包含 HTML+SVG 的品牌化 agent skill，支持导入导出 | 2.6.298 | MIT | 已收录，未安装 | [catalog/cathrynlavery-diagram-design.md](catalog/cathrynlavery-diagram-design.md) |

状态说明：`已收录，未安装` 表示只登记索引，尚未在本机投递。安装后把状态改为 `已安装` 并记下日期。

## 怎么选

- **pstack**：重流程、重验证、多模型并行；适合已经有明确任务、要「像工程团队一样干」的场景。
- **mattpocock/skills**：工具箱式，显式调用为主，强调 grilling / 共享语言 / TDD；控制权在人手里。
- **addyosmani/agent-skills**：生命周期最完整，反合理化表格 + 强制验证门禁；适合想让 agent 按完整流程走的场景。
- **cli-anything**：补齐「agent 操作本地专业软件」的能力；本仓库只保留生成器轨道（`skills/cli-anything/`，自有副本）。
- **meta-astryx**：需要 React 设计系统 / 组件库与主题时用；agent 通过 `astryx` 命令读组件与文档。
- **cathrynlavery-diagram-design**：需要出架构图、流程图、时序图等编辑风图表（HTML+SVG）时用。

## 维护规则

- 新条目从 [catalog/_template.md](catalog/_template.md) 复制，填完后更新本表与 `registry.json`。
- 版本、安装命令发生变化时同步更新对应条目和 registry。
- 收录标准见 [README.md](README.md)。
