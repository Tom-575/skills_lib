---
name: cli-anything
description: 把任意软件或代码仓库变成 agent 原生 CLI。按 HARNESS.md 的 7 阶段方法论生成带状态管理、REPL、--json、undo/redo、测试与 SKILL.md 的 CLI harness，也支持对已有 harness 做 refine / test / validate / list。用户要求给某软件造 CLI、让 agent 能命令行操作某系统、或扩展已有 CLI harness 时使用。
---

# CLI-Anything

## 何时使用

- 用户要给某个桌面/专业软件或某个系统仓库造 agent 原生 CLI。
- 用户要求按 cli-anything 方法论对已有 harness 做 refine、test、validate 或列出工具。

## 先读

1. `HARNESS.md`：完整方法论、架构标准、实现模式。所有阶段都按它执行，不即兴发挥。
2. 按任务读 `commands/<task>.md`：

| 任务 | 命令文档 | 要点 |
|---|---|---|
| 生成 CLI | `commands/cli-anything.md` | 入参必须是软件源码的本地路径或 GitHub 仓库 URL，不接受只给软件名 |
| 增量补全 | `commands/refine.md` | 对既有 harness 做缺口分析，增量加命令、测试、文档 |
| 跑测试 | `commands/test.md` | 运行测试并把结果写回 TEST.md |
| 校验 | `commands/validate.md` | 对照 HARNESS.md 标准审计 harness |
| 列出工具 | `commands/list.md` | 扫描已安装与已生成的 CLI |

## 资源

- `guides/`：专题指南（auto-save + `--dry-run`、session locking、mcp-backend、preview、PyPI 发布、SKILL.md 生成等），按需加载。
- `templates/SKILL.md.template`：为生成的 CLI 产出 SKILL.md 的模板。
- `skill_generator.py`：Phase 6.5 提取 CLI 元数据生成 SKILL.md。
- `repl_skin.py`：统一 REPL 皮肤，复制到生成 CLI 的 `utils/`。
- `preview_bundle.py`：预览包。
- `scripts/setup-cli-anything.sh`：上游安装脚本。
- `LICENSE`：Apache-2.0。

## 关键要求（摘要，详见 HARNESS.md）

- 输出到 `<software>/agent-harness/`，Python 3.10+，Click CLI。
- 同时支持一次性子命令、无子命令进 REPL、以及 `--json` 机器可读输出。
- 会话型 CLI 必须实现 auto-save 与 `--dry-run`。
- 测试含单元、E2E、子进程测试（`_resolve_cli()`）；全部通过并写入 TEST.md。
- Phase 6.5 生成 `skills/cli-anything-<software>/SKILL.md`。
- Phase 7 生成 `setup.py`，`pip install -e .` 后 `cli-anything-<software>` 在 PATH 可用。

## 来源

复制自 HKUDS/CLI-Anything（Apache-2.0），上游 commit `34f519533bc175d2fe287ab8316b0dd99bb9cc43`（2026-12-18）。上游仓库信息见 `catalog/cli-anything.md`；更新时重新复制并回填 commit。
