# mattpocock/skills

- **ID**：`mattpocock-skills`
- **来源**：https://github.com/mattpocock/skills
- **作者**：Matt Pocock
- **许可**：MIT
- **版本**：v1.3 系列（CHANGELOG 由 changeset 管理）
- **官网**：https://aihero.dev/skills
- **录入日期**：2026-12-04
- **状态**：已安装 2026-12-18（Trae 全局 `~/.trae-cn/skills`）
- **分桶**：installed
- **本地 clone 路径**：`vendored/mattpocock-skills`

## 解决什么问题

「Skills For Real Engineers」——小而可组合的工程 skill，反 vibe coding，不接管流程。针对四类失败模式：需求未对齐、缺少共享语言、缺少反馈循环、架构腐化。核心机制是 grilling（拷问式对齐）与 `GLOSSARY.md` / ADR 沉淀领域词汇。

## 安装

```bash
# Claude Code：默认自动更新
claude plugin install mattpocock-skills@claude-plugins-official

# Codex：启动时更新
codex plugin marketplace add mattpocock/skills
codex plugin add mattpocock-skills@mattpocock

# GitHub Copilot
copilot plugin marketplace add mattpocock/skills
copilot plugin install mattpocock-skills@mattpocock

# Gemini CLI：手动更新，重跑即可
gemini skills install https://github.com/mattpocock/skills.git --path skills/engineering
gemini skills install https://github.com/mattpocock/skills.git --path skills/productivity

# 其他 agent / 想要可编辑副本
npx skills@latest add mattpocock/skills -a <agent>   # cursor, opencode, devin, windsurf, amp, pi
npx skills@latest update
```

安装后每个业务仓库跑一次 `/setup-matt-pocock-skills`，配置 issue tracker、triage 标签和文档存放位置。

## 关键入口

- `/setup-matt-pocock-skills`：每个仓库一次
- `/ask-matt`：路由到合适的 skill
- `/grill-with-docs`：拷问需求，同时构建领域词汇和 ADR
- `/to-spec` → `/to-tickets` → `/implement` → `/code-review` → `/retro`：主流程
- `/tdd`、`/diagnosing-bugs`、`/handoff`、`/writing-for-agents`

## 结构要点

```text
skills/
├── engineering/     # user-invoked 与 model-invoked 混排
├── productivity/
├── in-progress/     # 未正式发布，不进 plugin.json
└── <skill>/SKILL.md + agents/openai.yaml
```

- **调用二分**：user-invoked 只编排，model-invoked 承载可复用纪律；前者可调后者，不能调另一个前者。
- `AGENTS.md` 是 `CLAUDE.md` 的 symlink；每个 skill 配 `agents/openai.yaml` 供 Codex 读取，不生成第二份副本。
- `.changeset/` + `CHANGELOG.md` + `.claude-plugin/plugin.json` 管理版本；CI 用安装器的 YAML parser 校验每个 `SKILL.md` frontmatter。

## 备注

- 插件（自动更新、只读）与 skills.sh（可编辑、手动更新）二选一，同一个 agent 两种都装会导致 skill 重复。
- 官网列 27 个稳定 skill；仓库里还有 `in-progress` bucket，不计入稳定清单。
- Home Repo Pattern 原文：https://www.aihero.dev/the-home-repo-pattern
- `writing-for-agents` 已复制为 skills_lib 自有可投递副本（`skills/writing-for-agents`），`vendored/` 保持只读。
