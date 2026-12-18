# Home Repo 入口

这是 `skills_lib`：一个 Home Repo，不是 skill 文件的堆放处。所有 agent 会话从这里启动。

每回合必读。只留改变决策的原则，导航交给各 repo 自己的路由器。默认按 poteto 模式工作（`poteto-mode` skill）。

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

## 通用工作准则（同步模板）

只放改变决策的原则；导航在各 repo 自己的路由器里，不在此复制。其他项目的初始 `AGENTS.md` 从本节同步。

### 触发条件

- 首条消息：先复述目标与最小改动，再动手
- 写代码前：先讲清数据形状与结构，再写逻辑
- 多步工作：切成可验证单元，每步以检查收尾，验证后再下一步
- 启动子 agent：简报首行让其先读本仓库规则文件，只给目标与文件路径，只收摘要回主线
- 交付前：对真实产物验证，未验证不说完成

### 原则

- **第一性原理** — 动手前重推：质疑前提，从零定形状，不继承旧假设
- **复用优先** — 造新东西前先搜现成（GitHub、文档、skill catalog），复用 > 重建
- **复刻参照** — 有成功参照就复刻再适配，不发明
- **最小改动** — 删 > 合并 > 改 > 加；不为假想需求加抽象
- **造杠杆** — 非琐碎工作造工具（脚本、生成器、codemod），不手工重复
- **教训入结构** — 同一教训第二次写就编码进 lint / 检查 / 脚本
- **中间产物不落根** — 快照/解析/载荷/日志/一次性脚本一律写 `test-artifacts/harvest/<任务>/`，根目录只留项目级文件
- **建模领域** — 有状态、多分支、重复形状：领域进结构（状态机、类型、表），不散条件
- **边界纪律** — 校验与错误处理守系统边界，信任内部类型
- **证明它工作** — 测试断言用户可观察的行为；不靠"能编译 / 看起来对"
- **追根因** — 调试追到系统第一次出错处；guard 只在状态合法时算修复
- **解释数字** — 测量前与报告前：找限制因素，排除误读
- **精炼** — 不影响决策的表述砍掉 50~90%，包括本文件
- **选项式决策** — 需要人拍板时给选项而非开放题：2~4 个，推荐项排首位并标注；可逆的自己决定，不问
- **自主坦诚** — 可逆直接做、呈现让纠偏；不可逆先停；可原型化的疑问建原型；不同意直说

### 工具导航

skill 按 description 自动触发；不知道用哪个时先问路由器：

- pstack → `poteto-mode`
- mattpocock/skills → `ask-matt`
- addyosmani/agent-skills → `using-agent-skills`

### 回复

- 短句，结论先行；论断标证据（实测 / 推断 / 猜测）
- 不给人能自己跑的检查
