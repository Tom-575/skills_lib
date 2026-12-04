# pstack

- **ID**：`cursor-pstack`
- **来源**：https://github.com/cursor/plugins/tree/main/pstack
- **作者**：poteto / lauren tan（React core team）
- **许可**：MIT
- **版本**：0.15.51（2026-12-04 可见）
- **录入日期**：2026-12-04
- **状态**：已收录，未安装
- **分桶**：installed
- **本地 clone 路径**：`vendored/cursor-plugins`（插件位于其中 `pstack/` 子目录）

## 解决什么问题

把 poteto 在 Cursor 日常使用的工程工作流封装成插件，目标是「少写代码、写更高质量且可验证的代码」。`/poteto-mode` 在任务开始时把请求匹配到 22 个 playbook 之一，并把 playbook 步骤逐字复制进 todo list，按步骤调用其他 skills 和 subagents。

## 安装

```text
# Cursor
/add-plugin pstack

# Claude Code
/plugin marketplace add cursor/plugins
/plugin install pstack@cursor-plugins
```

Claude Code 对第三方 marketplace 默认关闭自动更新：在 `/plugin` → marketplaces → `cursor-plugins` → enable auto-update 手动开启；单次更新用 `claude plugin update pstack@cursor-plugins`。Claude Code 中命令带命名空间前缀，如 `/pstack:poteto-mode`、`/pstack:setup-pstack`。

## 关键入口

- `/poteto-mode`：任何非平凡任务的默认入口
- `/setup-pstack`：选择 reasoning budget 与各角色使用的模型；Claude Code 中写入 `~/.claude/rules/pstack-models.md`
- `/poteto-help`：不确定该用哪个 skill / playbook 时

## 结构要点

```text
pstack/
├── .cursor-plugin/
├── agents/            # poteto-agent、comment-sicko
├── skills/            # 约 39 个 workflow / principle skills
├── docs/              # 含 Claude Code adapter
├── harness/pstack/    # Claude Code 用的生成副本
└── plugin.json
```

- 24 条 principle skills：laziness-protocol、foundational-thinking、prove-it-works、fix-root-causes、type-system-discipline、encode-lessons-in-structure 等。
- `harness/pstack/` 是生成副本；改动 pstack 后必须运行 `node scripts/generate-pstack-harness-trees.mjs`，CI 会检查副本是否过期。
- 引用但不打包 `cursor-team-kit` 的 `deslop`、`control-cli`、`control-ui`；要用完整集合需同时装该插件。

## 备注

- 没有默认 planning skill，作者明确表示「the best spec is code」，需要时用 `/poteto-mode` 覆盖。
- `automations/benny/` 是 dormant 的 Slack issue triage 包，cursor-only，不走 slash skill 注册。
- 模型路由默认 Opus-first；默认值变化后，旧配置会保持不变，需重跑 `/setup-pstack`。
