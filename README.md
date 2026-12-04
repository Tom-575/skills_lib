# skills_lib

一个 Home Repo：集中管理你常用的 skill 仓库索引、自有 skill 和共享文档。按 Matt Pocock 的 Home Repo Pattern 组织。

## 目录

```
skills_lib/
├── AGENTS.md          会话入口与导航指针
├── CLAUDE.md          一行指向 AGENTS.md
├── CATALOG.md         收录总索引
├── catalog/           每个外部 skill 仓库一张名片
├── skills/            你自己写的 skill（唯一副本，纳入 git）
│   └── _inbox/        草稿区
├── vendored/          上游 clone，gitignore，只读
├── registry.json      机器可读清单：来源 / 安装 / 投递
├── scripts/           同步脚本
└── docs/              跨项目术语、规范、ADR、仓库指针
```

## 三层模型

1. **入口层**：`AGENTS.md` 是会话起点，按任务需要指向各条目。
2. **唯一副本层**：`catalog/` 是索引，`skills/` 是自有 skill 的唯一副本，`docs/` 是共享规范与术语。
3. **投递层**：`vendored/` 放上游 clone（不入库），按需链接到 agent 的 skills 目录。

## 常用操作

```powershell
# 按 registry.json 拉取或更新所有上游 clone
./scripts/sync.ps1

# 把某个 vendored 仓库的 skills 链接到 WorkBuddy 用户级目录（Windows junction，无需管理员）
New-Item -ItemType Junction -Path "$env:USERPROFILE\.workbuddy\skills\pstack" -Target "E:\project\skills_lib\vendored\cursor-plugins\pstack\skills"
```

## 收录标准

- 最近 30 天实际用过至少 3 次，或已成为某个固定工作流的入口。
- 收录时登记：来源、用途、安装命令、版本、许可、是否被采用。
- 外部 skill 只收索引；只有你打算修改的才复制进 `skills/`。

## 自有 skill

- `skills/home-repo-setup/`：把 Matt Pocock 的 Home Repo 搭建提示词改造成可复用 skill。首次运行走搭建流程；检测到已有 Home Repo 时自动切到只读审计，只报差异不改文件。

## 注意

- `vendored/` 与 `.env*` 已 gitignore。
- `.workbuddy/` 是项目数据目录，不要删除。
