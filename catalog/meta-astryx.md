# meta/astryx

- **ID**：`meta-astryx`
- **来源**：https://github.com/meta/astryx
- **作者**：Meta（Astryx）
- **许可**：MIT
- **版本**：0.7.37（`@astryxdesign/core` / `@astryxdesign/cli`，2026-12-30；插件 manifest 0.1.0）
- **录入日期**：2026-12-30
- **状态**：已收录，未安装
- **分桶**：shared
- **本地 clone 路径**：`vendored/meta-astryx`（sparse + blobless，仅检出 `plugins/`、`.claude-plugin/`、`.agents/`）

## 解决什么问题

Meta 开源的设计系统（Beta）：150+ 可访问 React 组件、品牌级主题、暗色模式、模板与 CLI 打包成一套系统，面向「人和 agent 一起写 UI」。agent 通过 `astryx` 命令读组件/模板/文档，避免凭空猜 API 和硬编码样式。

## 安装

```bash
# 项目内（React 19+，peer deps 需一起装）
npm install @astryxdesign/core @astryxdesign/theme-neutral @stylexjs/stylex
npm install -D @astryxdesign/cli
npx @astryxdesign/cli init        # 写入 AGENTS.md/CLAUDE.md 的 Astryx 指南

# 全局 CLI（任意目录可用 astryx）
npm i -g @astryxdesign/cli

# Claude Code 插件（只带 agent skill）
claude plugin marketplace add meta/astryx
claude plugin install astryx@astryx
```

## 关键入口

- `astryx init`：初始化项目，输出上手步骤并把 Astryx 指南写入 `AGENTS.md`/`CLAUDE.md`
- `astryx build "<页面用途>"`：从模板起手，推荐页面骨架
- `astryx template <name> <path>`：脚手架模板；`astryx component <Name>`：读组件 props
- `astryx docs <topic>` / `astryx search '<关键词>'`：查文档与组件
- `swizzle`：把组件源码弹出到项目内自行拥有

## 结构要点

```text
plugins/astryx/             agent 插件（.claude-plugin / .codex-plugin + skills/astryx/SKILL.md）
packages/core/              @astryxdesign/core，组件库（StyleX 编写，消费方可用任意 CSS 覆盖）
packages/cli/               @astryxdesign/cli，astryx 命令与 agent 文档生成
packages/theme-*/           多套主题包（neutral、matcha、stone、gothic、chocolate、y2k、butter…）
packages/build/ charts/ richtext/ vega/ native/ lab/   周边包
```

- agent skill（`plugins/astryx/skills/astryx/SKILL.md`）由 CLI 源码 `renderComputerAgentText` 生成，只做路由：真正内容靠 `astryx` 命令按项目版本回答。
- 主题即 CSS 自定义属性覆盖，无需 fork 组件源码；组件内部结构开放，可组合。
- 跨 Claude Code / Codex 提供 plugin marketplace；全局安装时同一份 skill 写到 `~/.agents/skills/astryx/SKILL.md`。

## 备注

- 仓库约 1.4GB、2 万+ 文件（含文档站与 Storybook），不做完整 clone；`vendored/meta-astryx` 为 `--depth 1 --filter=blob:none --sparse` 克隆，仅检出 agent 插件相关目录，检出于 commit `286c42c`（2026-12-30）。
- 依赖 React 19+；不需要构建插件/PostCSS/Babel 配置。
- 与设计/UI 类 skill（如 diagram-design、frontend-ui-engineering）互补：astryx 是组件与主题的权威来源。
