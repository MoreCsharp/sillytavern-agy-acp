# sillytavern-agy-acp · 特殊增强版 (`enhanced` 分支 / `v1.1.14-enhanced.1`)

> **分支说明**：本分支是原版 [sillytavern-agy-acp (`main` 分支)](https://github.com/isomerpoi/sillytavern-agy-acp) 的**独立特殊增强版**，完整继承 `v1.1.14` 全部零依赖、**一键在线检查与原子更新**、**免更新自动拉取最新模型（如 Helium）**、单会话 85%～91% KV 缓存复用、`hide` 滑窗继承、数据库表格按行增量与移动端本地桥接能力，并新增专为酒馆（SillyTavern）角色扮演打造的**单会话隔离增强管线**。
>
> 如果你只需要最纯粹、风控面最小的官方原版，请使用 [`main` 分支](https://github.com/isomerpoi/sillytavern-agy-acp/tree/main)。

> [!CAUTION]
> **高风控与合规必读（开启增强项前请务必看完）**
> 1. **禁止主力号**：Google Antigravity 个人订阅面向单人开发，通过本地桥接接入酒馆本身即处于条款边缘；**特别是本增强版中可选的「自定义主 Agent 模式（`--agent`）」会剥离官方默认编程提示词，社区已有多起配合桥接 2 天内封号或限权的真实案例**。请**务必仅使用独立测试小号**，切勿使用主力账号，风险自担。
> 2. **默认全安全档位**：安装后默认处于「官方原版安全模式（`standard`）」，高风险功能需你自己在面板手动选择并二次确认才会启用。
> 3. **零全局污染承诺**：本增强版生成的临时 `SKILL.md` 与自定义 Agent `.md` 文件**严格只写入本插件隔离目录 `workspaces/<chatKey>/<modelFamily>/.agents/`**，会话关闭即自动销毁，**绝不写入或修改 `~/.gemini/config/`**，绝不影响你电脑上 Antigravity IDE 或其他项目的正常使用。
> 4. 本插件依然死守全部原版安全边界：零第三方依赖、不读取 `.gemini` 凭据、不修改 `agy` 二进制、强制仅绑 `127.0.0.1`、单用户守卫、单账号全局串行队列、全工具权限拦截。

---

## 特殊增强版特性（v1.1.14-enhanced.1）

- **同步主线 `v1.1.14` 一键在线检查与原子更新（独立追踪 `enhanced` 通道）**：在酒馆面板与手机控制台均可一键「检查更新」与「立即在线更新」，支持 `git clone` 与压缩包解压安装、代理穿透、CRC32 + `node --check` 语法预检与失败回滚、保留 `runtime-config.json` 并自动同步前端扩展（且严守通道隔离，不会误刷回原版）。
- **同步主线 `v1.1.13` 免更新自动发现最新模型**：谷歌推送新模型（如 `gemini-helium-low/medium/high/xhigh` 或未来任意新模型）后无需更新插件、无需重启酒馆，点连接拉取 `/v1/models` 或建会话时自动实时同步。

所有增强开关均可在 **SillyTavern「扩展 → AGY ACP 额度与控制台」** 与 **手机/桌面独立控制台（`http://127.0.0.1:8770/`）** 中热切换并自动持久化（`runtime-config.json`）；切换影响系统提示词的开关后，下一轮自动平滑重建会话立即生效，后续轮次继续保持 85%+ 云端 KV 缓存命中。

1. **三档提示词注入模式（单会话目录严格隔离）**：
   - **官方原版安全模式（`standard`，默认）**：与 `main` 主线行为 100% 一致，风控最低。
   - **工作区 Skill 增强模式（`skill`，低风控推荐）**：**不传 `--agent`，保留官方默认 Agent**，仅在当前会话隔离目录写入 `.agents/skills/st-rp-context/SKILL.md` 与酒馆纯文本沉浸叙事指导，零全局污染。
   - **自定义主 Agent 模式（`custom_agent`，高封号风险 · 仅限小号）**：仅在当前会话隔离目录写入 `.agents/agents/st-rp-writer.md`（通用去猫娘版酒馆 RP 模板，去除全部工具列表 `tools: []`），并通过 `agy acp --agent st-rp-writer` 启动；支持在面板补充「附加指令」微调文风。
2. **AGY 冲突旧破限词自动清洗（默认开启）**：
   - 在出站发送前自动清理传统酒馆预设中残留的 `[Reset Role]`、`Two models take turns to respond.` 等特征句，避免在 AGY 上触发 `Model unavailable` 死循环或抬高模型警觉。
3. **出站敏感词台湾注音化（可选，默认关闭）**：
   - **零第三方依赖**静态词表（内置 100+ 简繁高频敏感词 + 单字自动推导索引 + 支持玩家自定义扩展词条与 `原词=替换` 映射），仅在出站边界转换，**绝不干扰楼层锚点指纹、世界书增量或 KV 缓存命中**。
   - 自动保护 `<update>`、`<updatevariable>`、`<meow_FM>`、`<char_date>`、`<style>`、`<script>`、HTML 标签属性与 Markdown 代码块不被破坏；首次触发注音时自动附带 `[Bopomofo Reading Note]` 指示模型正常输出简体中文。
4. **首轮固定上下文缓冲填充（可选，默认关闭）**：
   - 使用 `<layout_calibration_noise ignore="true">` 包裹确定性前缀文本，**仅在会话首轮写入系统提示词，第 2～N 轮绝不重复发送，不破缓存**。
   - 目标长度支持 `500 ~ 20000` 字（默认 `3000` 字）；留空即使用本项目全新原创编写的中性文化科普散文，也支持直接粘贴你自己的自定义背景文本。

---

## 安装教程（特殊增强版）

### 电脑 / Linux SillyTavern 服务端插件

方式一（下载 Release ZIP）：在 Releases 下载 **`agy-acp-plugin-enhanced.zip`**，解压至 `SillyTavern/plugins/agy-acp/`，重启酒馆。

方式二（Git 克隆 `enhanced` 分支）：

```bash
cd SillyTavern/plugins
git clone -b enhanced https://github.com/isomerpoi/sillytavern-agy-acp.git agy-acp
```

### 酒馆前端「额度与控制台（特殊增强版）」扩展

在 SillyTavern 顶部 **「扩展 → 安装扩展」** 中安装本仓库并切到 `enhanced` 分支（或直接将 ZIP / 仓库中的 `manifest.json` 与 `ui/` 目录放入 `SillyTavern/data/default-user/extensions/agy-acp-ui/`）后刷新网页即可。

### 安卓 Termux 纯本地一键部署（增强版）

```bash
curl -fsSL https://raw.githubusercontent.com/isomerpoi/sillytavern-agy-acp/enhanced/android-termux.sh | bash
```

启动后在手机浏览器打开 **`http://127.0.0.1:8770/`** 即可看到完整的「特殊增强版控制」面板（所有开关与酒馆桌面端完全同步）。

---

## 新增环境变量（可选）

除继承 `main` 分支全部环境变量外，增强版额外支持：

| 环境变量 | 默认值 | 说明 |
|---|---|---|
| `AGY_ACP_PROMPT_MODE` | `standard` | 初始模式：`standard` / `skill` / `custom_agent`（面板修改后会持久化覆盖） |
| `AGY_ACP_SANITIZE_LEGACY` | `1` | 设为 `0` 关闭旧破限冲突词自动清洗 |
| `AGY_ACP_BOPOMOFO` | `0` | 设为 `1` 默认开启出站敏感词台湾注音化 |
| `AGY_ACP_PADDING` | `0` | 设为 `1` 默认开启首轮固定上下文缓冲填充 |
| `AGY_ACP_PADDING_CHARS` | `3000` | 首轮缓冲填充目标字数（`500`～`20000`） |

---

## 致谢与开源许可说明（详见 [NOTICE](./NOTICE)）

本特殊增强版在开发过程中获得了以下原作者的经验分享与授权支持，特此致谢：

- **类脑 / Discord 坛友 `123333`**：
  - 攻略贴中的 AGY 提示词优先级实测结论、冲突旧破限词避坑经验及方案一安全边界声明（CC BY 开放使用）；
  - 经 `123333` 授权基于其 `exp.md` 模板去猫娘化改编的通用酒馆 RP 自定义主 Agent 结构（移除个人人设与工具列表，隔离运行于单会话目录）。
- **GitHub 项目 [`FACK-ANTHROPEEC/Tavern-In-AGY`](https://github.com/FACK-ANTHROPEEC/Tavern-In-AGY)**（Apache License 2.0）：
  - 参考其出站敏感词台湾注音化（结构标签保护 + `[Bopomofo Reading Note]`）与 `<layout_calibration_noise ignore="true">` 缓冲包裹思路，采用零第三方依赖 JS 独立重写并适配至有状态单会话 KV 缓存架构；
  - 本项目未复制其基于维基百科的 `prompt-padding-corpus.ts`，默认填充语料均为本项目全新原创撰写。

完整协议与署名细节见根目录 [LICENSE](./LICENSE) 与 [NOTICE](./NOTICE)。
