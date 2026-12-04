---
name: home-repo-setup
description: 建立或审计一个 Home Repo。盘点多个 git 仓库与共享材料，按 shared/duplicate/repo-specific/installed 分桶，生成 AGENTS.md 导航指针和迁移计划。用户显式调用，用于搭建多仓库 agent 工作入口，或在已有 Home Repo 时做只读差异审计。
---

# Home Repo 搭建与审计

## 何时使用

- 用户提出「搭建 Home Repo」「把多个项目的 skill 和 AGENTS.md 集中管理」「检查我的 Home Repo 是否还和现实一致」。
- 用户显式输入 `/home-repo-setup` 或点名本 skill。

不要自动触发。本 skill 负责编排，按 user-invoked / model-invoked 二分，它不应被另一个 skill 调用，也不替用户做决策。

## 两种模式

先只读检测当前工作区：

- 若存在 `AGENTS.md`、`CATALOG.md`、`registry.json`，且 `AGENTS.md` 含 `Other Repos` 或等价指针 → **审计模式**。
- 否则 → **搭建模式**。

审计模式只做 Step 1–3 的只读版本：盘点、分桶、列出差异与建议；**不执行 Step 4**，不移动、不删除、不重命名任何文件。任何写操作都需要用户逐项确认后另行授权。

## 工作规矩

1. 事实自己查：文件系统、`git`、`gh`；范围搜索可用子 agent。只把「决策」交给用户。
2. 分轮提问：问题编号，每个都给推荐答案，措辞做到回「yes」即采纳；依赖未决问题的留到下一轮。
3. 在 Step 3 的计划被明确批准前，全程只读。
4. 不读 `.env` 和其他密钥文件，不把密钥写进任何索引或输出。
5. 个人目录（home、Desktop、Downloads、Documents）只扫描、不改动；任何删除或移动必须列出完整路径并先取得确认。
6. 本仓库约定：`catalog/` 存外部仓库名片，`CATALOG.md` 是总索引，`registry.json` 是机器清单，`skills/` 只放自有 skill 的唯一副本，`vendored/` 是只读上游 clone。新增内容要同步这些文件。

## Step 1：盘点仓库

扫描 home 目录下所有 git 仓库，跳过依赖目录（`node_modules`、`.venv` 等）。对每个记录：路径、remote、可见性、最后提交日期。

第一轮问：

1. 哪些仓库要接入？（推荐最近有提交的）
2. Home Repo 放哪里、是新建还是已有？（推荐放在其他仓库旁边的新私有仓库）
3. 个人用还是团队共用？
4. harness 启动时加载 `AGENTS.md`、`CLAUDE.md` 还是两者？（按实际配置推荐）

完成条件：每个发现的仓库都被标记为 in/out，另外三个问题都有答案。

## Step 2：盘点共享材料

在选中仓库与用户级 skill 目录中，找出：所有含 `SKILL.md` 的目录、`AGENTS.md` / `CLAUDE.md`、面向 agent 的规范、术语表、ADR。

每项归入恰好一个桶：

- `shared`：跨仓库通用
- `duplicate`：多处副本，diff 后标出最新
- `repo-specific`：只属于某个仓库
- `installed`：来自已发布 skills 仓库或 marketplace

完成条件：每项都有且只有一个桶。

## Step 3：出计划待批准

输出表格：每项、当前位置、目标位置。

- `shared` / `duplicate` → Home Repo 一份（取最新）
- `repo-specific` → 留原仓库
- `installed` → 保持安装，不搬

表下附 `AGENTS.md` 草案：简短开头 + `Other Repos` 段，每个仓库一行：

```text
<name> (<what it is>): <local path>. Clone from <remote> if missing.
```

需要提示的地方加一句，如「先读它的 AGENTS.md」。超过约 20 个仓库时按领域拆成 `repos/*.md` 并在入口指向。

本仓库额外要求：把新增或变更同步到 `CATALOG.md` 与 `registry.json` 的计划也写进表里。

继续分轮解决悬而未决项。完成条件：用户明确批准表格和 `AGENTS.md` 草案。

## Step 4：执行（仅搭建模式，且已获批准）

1. 创建 Home Repo 与 `AGENTS.md`；若 harness 加载的是别的文件，加一行指向 `AGENTS.md`。
2. 复制 `shared` 项，保持 skill 目录完整。
3. 在各子仓库新分支上删除已搬走的副本；`repo-specific` 保留。
4. 提交；推不推送由用户决定。

完成条件：表格每行都有结果；报告各仓库创建的分支、跳过的项及原因。

## 参考

- 原文：The Home Repo Pattern https://www.aihero.dev/the-home-repo-pattern
- 本仓库术语：`docs/glossary.md`
