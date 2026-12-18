---
name: skills-lib
description: skills_lib Home Repo 的会话入口与导航。说明仓库定位、会话开始时读什么、已录入的外部 skill 仓库位置、仓库工作规则与按任务查哪份文档。在 skills_lib 仓库内维护 catalog/registry、同步或安装 skill 时使用。
---

# skills_lib（Home Repo 导航）

这是 `skills_lib`：一个 Home Repo，不是 skill 文件的堆放处。所有 agent 会话从这里启动。

## 会话开始时

1. 先读 `CATALOG.md`（总索引），只打开当前任务相关的 `catalog/*.md`，不要一次读完所有条目。
2. 需要知道「装了什么、装在哪」时读 `registry.json`。
3. 要改某个 skill 时才进入 `skills/`；外部 skill 仓库在 `vendored/`，只读。

## Other Repos（已录入的外部 skill 仓库）

- **pstack**（poteto 的 Cursor 工程工作流插件）：`vendored/cursor-plugins`，源 https://github.com/cursor/plugins/tree/main/pstack → `catalog/cursor-pstack.md`
- **mattpocock/skills**（Skills For Real Engineers）：`vendored/mattpocock-skills`，源 https://github.com/mattpocock/skills → `catalog/mattpocock-skills.md`
- **addyosmani/agent-skills**（生产级工程技能包）：`vendored/addyosmani-agent-skills`，源 https://github.com/addyosmani/agent-skills → `catalog/addyosmani-agent-skills.md`
- **cli-anything**（软件/系统转 agent 原生 CLI 生成器）：自有副本 `skills/cli-anything`，源 https://github.com/HKUDS/CLI-Anything → `catalog/cli-anything.md`

每个条目的本地 clone 路径写在 `registry.json` 的 `clone_path` 字段。路径不存在时按需 clone；已存在则直接读取，不要重复 clone。

## 工作规则

- 外部仓库在 `vendored/` 中只读，不改、不提交。要改某个 skill 时先复制进 `skills/`，并在 `CATALOG.md` 里标记为自有。
- 同一个 agent 不要既装插件又复制同名 skill 文件，否则 skill 会出现两份。
- 不读取 `.env` 及其他密钥文件，也不把它们写进任何索引。
- 新增收录按 `catalog/_template.md` 建条目，同时更新 `CATALOG.md` 和 `registry.json`。
- `docs/glossary.md` 是本仓库术语的权威来源；消费项目的术语表不在本仓库维护。

## 何时读什么

- 选 skill / 判断适用场景 → `CATALOG.md` → 对应 `catalog/*.md`
- 安装、更新、clone → `registry.json` + `scripts/sync.ps1`
- 写自己的 skill → `skills/` 与 `skills/_inbox/`
