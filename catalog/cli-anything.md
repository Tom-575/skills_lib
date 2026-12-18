# CLI-Anything

- **ID**：`cli-anything`
- **来源**：https://github.com/HKUDS/CLI-Anything
- **作者**：HKUDS（HKU Data Intelligence Lab）+ 社区贡献者
- **许可**：Apache-2.0
- **版本**：跟随默认分支（main，2026-11-20 最后提交）
- **录入日期**：2026-12-18
- **状态**：已收录，未安装
- **分桶**：installed
- **本地 clone 路径**：`vendored/cli-anything`

## 解决什么问题

「Making ALL Software Agent-Native」——核心是**生成器**：给没有官方 API 的桌面/专业软件或代码仓库（GIMP、Blender、LibreOffice、FreeCAD、Kdenlive 等）生成 agent 原生 CLI：结构化命令、JSON 输出、REPL、undo/redo、配套测试与 `SKILL.md`。生成器在 `cli-anything-plugin/`，入口 `/cli-anything <path-or-repo>`，走 7 阶段流程。
次要入口是 CLI-Hub 消费者侧（meta-skill + `cli-hub` 包管理器）：先搜现成 CLI，没有再用生成器造。

## 安装

```bash
# 生成器（本仓库主要价值）：Claude Code
/plugin marketplace add HKUDS/CLI-Anything
/plugin install cli-anything

# 生成器：Cursor（已有本地 clone 时可直接跑）
./cursor-plugin/scripts/install.ps1

# 生成器：手动复制（通用）
cp -r CLI-Anything/cli-anything-plugin ~/.claude/plugins/cli-anything

# 次要：消费者侧，找现成 CLI
npx skills add HKUDS/CLI-Anything --skill cli-hub-meta-skill -g -y
# 按单个软件装现成 CLI skill，例如 Blender
npx skills add HKUDS/CLI-Anything --skill cli-anything-blender -g -y
pip install cli-anything-hub && cli-hub install gimp
```

## 关键入口

- `/cli-anything <path-or-repo>`：7 阶段生成完整 CLI harness（Analyze → Design → Implement → Plan Tests → Write Tests → Document → Publish）
- `/cli-anything:refine <path> [focus]`：对既有 harness 做缺口分析并增量补命令
- `/cli-anything:test`、`/cli-anything:validate`、`/cli-anything:list`：测试 / 校验 / 列出
- `cli-hub list|search|info|install|launch`：消费者侧，浏览并安装 CLI-Hub 里的现成工具
- `cli-hub matrix preflight <matrix>`：多工具工作流矩阵，「先体检再按需安装」
- `cli-anything-<name> [--json]`：安装后的单个 CLI，无子命令进入 REPL

## 结构要点

```text
CLI-Anything/
├── skills/                  # 各 CLI 的规范 SKILL.md（npx skills 入口）
├── cli-hub-meta-skill/      # CLI-Hub 发现/安装 meta-skill
├── cli-hub/                 # pip 包 cli-anything-hub 源码
├── cli-anything-plugin/     # 生成器核心：HARNESS.md、commands/、guides/、templates/
├── cursor-plugin/           # Cursor 生成器插件与安装脚本
├── .pi-extension/           # Pi Coding Agent 扩展
├── .claude-plugin/          # Claude Code marketplace 定义
├── <app>/                   # 每个软件一个 harness 目录（blender、gimp、libreoffice…）
└── registry.json            # CLI-Hub 注册表（另有 public_registry.json、matrix_registry.json）
```

- `cli-anything-plugin/HARNESS.md` 是 7 阶段方法论规范，所有命令引用它；细节点被拆到 `guides/` 按需加载。
- 每个 harness 有真实后端测试与 E2E 证据，`skills/<skill-id>/SKILL.md` 与包内 `skills/` 副本由 CI 校验一致。
- 跨平台适配：Claude Code、Cursor、Codex、Pi、OpenCode、OpenClaw、Qodercli、Goose 等。

## 备注

- 本仓库只收生成器轨道：已把 `cli-anything-plugin/` 复制为自有 skill `skills/cli-anything/`（含 `SKILL.md`、`HARNESS.md`、`commands/`、`guides/`、`templates/`、`scripts/`、`skill_generator.py`、`repl_skin.py`、`preview_bundle.py`、`LICENSE`），其他项目直接从 `skills/cli-anything/` 同步。消费者侧 `cli-hub-meta-skill` 未收录。
- 复制时的上游 commit：`34f519533bc175d2fe287ab8316b0dd99bb9cc43`（2026-12-18）。
- 依赖 Python 3.10+；包装的是真实桌面软件时需另装对应软件（GIMP、Blender、LibreOffice 等）。
- Windows 下 Claude Code 需要 bash（Git for Windows 或 WSL），否则可能报 `cygpath: command not found`。
- 仓库较大（含几十个软件 harness 与测试），本地只用 `--depth 1` clone。
- 社区 PR 活跃，注册表与 harness 数量持续增长；升级按默认分支重新拉取即可。
