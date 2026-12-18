# skills_lib

一个跨项目的 skill 枢纽（skill hub）：集中收录外部 skill 仓库、维护自有 skill 的唯一副本，让其他项目按需取用和同步，而不是各自拷贝一份。

## 它做什么

- **共享 skill**：`skills/` 下的 skill 是唯一副本，其他项目通过 GitHub 直接安装或克隆取用。
- **外部仓库索引**：`catalog/` 为每个收录的外部 skill 仓库记录来源、版本、许可和安装方式，总览见 `CATALOG.md`，机器可读清单见 `registry.json`。
- **统一工作准则**：`AGENTS.md` 是可直接复制到任意项目的通用工作准则；本仓库自身的导航放在 `skills/skills-lib`。

## 在其他项目取用 skill

通过 GitHub 直接安装某个 skill：

```bash
npx skills add Tom-575/skills_lib --skill cli-anything -g -y
npx skills add Tom-575/skills_lib --skill skills-lib -g -y
npx skills add Tom-575/skills_lib --skill home-repo-setup -g -y
```

或克隆后用统一脚本把 skill 投递到目标目录（Windows 目录 junction）：

```powershell
git clone --depth 1 https://github.com/Tom-575/skills_lib.git
./scripts/skills-lib.ps1 install -TargetDir <你的 skills 目录>
./scripts/skills-lib.ps1 install -TargetDir <你的 skills 目录> -Skills cli-anything
```

其他项目只需工作准则时，直接复制本仓库 `AGENTS.md`，或用脚本同步：`./scripts/skills-lib.ps1 sync -Project <项目根目录>`。

## 统一脚本

`scripts/skills-lib.ps1` 是四个分支的统一入口：

```powershell
# 安装：把 skill junction 到目标 skills 目录（默认全部，-Skills 可指定逗号分隔的名字）
./scripts/skills-lib.ps1 install -TargetDir <目录> [-Skills cli-anything,skills-lib]

# 更新：拉取 skills_lib，可选同步 vendored 上游 clone，并重新投递
./scripts/skills-lib.ps1 update [-TargetDir <目录>] [-WithVendored] [-Proxy http://127.0.0.1:7897]

# 同步：把根 AGENTS.md 复制到目标项目根目录
./scripts/skills-lib.ps1 sync -Project <项目根目录>

# 维护：校验 registry.json、catalog 文件、CATALOG.md 与 skills/ 一致性
./scripts/skills-lib.ps1 maintain
```

只更新 vendored 上游 clone 仍可用 `./scripts/sync.ps1`。

## 可用 skill

| Skill | 说明 |
|---|---|
| `skills/skills-lib` | 本仓库导航与统一操作入口（安装/更新/同步/维护） |
| `skills/writing-for-agents` | 面向 agent 的文档写作规范：skill、AGENTS.md、CLAUDE.md 的写法（复制自 mattpocock/skills，MIT） |
| `skills/cli-anything` | 把软件或系统仓库变成 agent 原生 CLI 的 7 阶段生成器（复制自 HKUDS/CLI-Anything，Apache-2.0） |
| `skills/home-repo-setup` | Home Repo 搭建与只读审计 |
| `skills/writing-for-agents` | 面向 agent 的文档写作规范（复制自 mattpocock/skills，MIT） |

## 目录结构

```
skills_lib/
├── AGENTS.md          通用工作准则（可同步给其他项目）
├── CLAUDE.md          一行指向 AGENTS.md
├── CATALOG.md         外部 skill 仓库总索引
├── catalog/           每个外部仓库一张名片
├── skills/            自有 skill 的唯一副本
├── vendored/          上游 clone（gitignore，只读）
├── registry.json      机器可读清单：来源 / 安装 / 投递
├── scripts/           skills-lib.ps1（统一入口）/ sync.ps1
├── docs/              跨项目术语、规范、ADR、仓库指针
└── test-artifacts/    中间产物（gitignore）
```

## 给 AI agent

- 找 skill：先读 `CATALOG.md`，再打开相关的 `catalog/*.md`；本仓库自有的 skill 直接看 `skills/`。
- 在消费项目里取用：在项目根执行 `npx skills add Tom-575/skills_lib --skill <name> -g -y`，或把 `skills/<name>/` 复制/junction 到该项目的 skills 目录。
- 维护规则：`vendored/` 只读；要修改某个外部 skill 时先复制进 `skills/` 并在 `CATALOG.md` 标记为自有；新增收录同步更新 `CATALOG.md` 与 `registry.json`。
- 工作准则：直接采用或复制本仓库 `AGENTS.md`。

## 收录外部 skill 仓库

- 标准：最近 30 天实际用过至少 3 次，或已成为某个固定工作流的入口。
- 流程：从 `catalog/_template.md` 新建条目，填写来源、用途、许可、版本、安装方式，并更新 `CATALOG.md` 与 `registry.json`。
- 只收索引；需要修改的 skill 才复制进 `skills/` 并标记为自有。`vendored/` 中的上游仓库只读。

## 注意

- `vendored/`、`test-artifacts/`、`.env*` 已 gitignore。
- 外部仓库许可见各 `catalog/*.md` 条目。
