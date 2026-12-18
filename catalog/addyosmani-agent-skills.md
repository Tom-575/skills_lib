# addyosmani/agent-skills

- **ID**：`addyosmani-agent-skills`
- **来源**：https://github.com/addyosmani/agent-skills
- **作者**：Addy Osmani（Creator），Federico Bartoli、Joan León（Collaborators）
- **许可**：MIT
- **版本**：0.6.19（2026-12-03）
- **录入日期**：2026-12-04
- **状态**：已安装 2026-12-07（DSH 用户级）、2026-12-18（Trae 全局 `~/.trae-cn/skills`）
- **分桶**：installed
- **本地 clone 路径**：`vendored/addyosmani-agent-skills`

## 解决什么问题

「Production-grade engineering skills for AI coding agents」——把资深工程师的工作流、质量门禁和最佳实践写成 `SKILL.md`，让 agent 按 Define → Plan → Build → Verify → Review → Ship 的完整生命周期执行，而不是走最短路径跳过 spec、测试和审查。

## 安装

```bash
# 任意 agent，最快路径
npx skills add addyosmani/agent-skills
npx skills add addyosmani/agent-skills --list
npx skills add addyosmani/agent-skills --skill code-review-and-quality

# Claude Code
/plugin marketplace add addyosmani/agent-skills
/plugin install agent-skills@addy-agent-skills

# Codex（v0.122+）
codex plugin marketplace add addyosmani/agent-skills
codex plugin add agent-skills@agent-skills

# Gemini CLI
gemini skills install https://github.com/addyosmani/agent-skills.git --path skills
```

Cursor 没有一键命令：把 `skills/` 同步到 `.cursor/skills/`，短策略放 `.cursor/rules/*.mdc`，不要把完整 skill 粘进 rules。Windsurf、OpenCode、Copilot、Kiro 各有对应 `docs/*-setup.md`。

## 关键入口

10 个 slash commands：`/spec`、`/plan`、`/build`、`/test`、`/constraints`、`/review`、`/webperf`、`/a11y`、`/code-simplify`、`/ship`。Claude Code 中若与内置命令冲突，用 `/agent-skills:review` 命名空间形式。

- `/build auto`：一次批准计划后自主实现所有任务，每个任务仍 TDD 且单独 commit。
- 26 个 skill = 25 个生命周期 skill + 1 个 meta skill `using-agent-skills`。
- 5 个 personas：`code-reviewer`、`test-engineer`、`security-auditor`、`web-performance-auditor`、`accessibility-auditor`。
- 7 份参考检查清单在 `references/`。

## 结构要点

```text
skills/        26 个可移植 SKILL.md，所有集成共享的核心
agents/        5 个 persona
references/    7 份检查清单
commands/      lifecycle command wrappers
hooks/         lifecycle hooks
evals/         26 个 routing 用例
```

每个 skill 统一包含 frontmatter、Overview、When to Use、Process、Rationalizations（反合理化表）、Red Flags、Verification。强调 process not prose、verification is non-negotiable、progressive disclosure。

## 备注

- Windows / macOS 若报 `git@github.com: Permission denied (publickey)`，用 `git config --global url."https://github.com/".insteadOf git@github.com:` 改写为 HTTPS。
- skills 是纯 Markdown，可用于任何接受 system prompt / instruction file 的 agent；支持 70+ 工具。
- 理念来源：《Software Engineering at Google》与 Google engineering practices guide。
