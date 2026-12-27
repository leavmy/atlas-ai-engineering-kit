# ATLAS Kit

一套通用的 AI 工程与自动化执行底座（Google AI Pro / Antigravity），核心覆盖四大类任务：日常代码开发、网站运营/自动化工作流、批量信息筛选研究、内容创作。

## 文件清单

| 文件 | 用途 |
|---|---|
| `AGENTS.md` | 全局精简规则：模型与配额路由、验收标准、不可协商规则（<50 行） |
| `hooks.json` | 原生生命周期 Hook 配置（atlas-safety-guard） |
| `scripts/pre-tool-guard.ps1` | 前置物理拦截：拦截自动发邮件/私信/短信、直推 main/master、强推、硬编码私钥/Google API Key |
| `scripts/post-tool-guard.ps1` | 写入后密钥扫描：扫描目标文件与 src/ 下的私钥/Google API Key 并告警 |
| `skills/atlas-workflow/SKILL.md` | 核心工作流技能：上下文卫生、任务升级阶梯、多智能体编排、契约优先、五层机械约束、冷眼审查 |
| `skills/decision-triage/SKILL.md` | 批量初筛分流技能：gemini-decision-1 零输出 token 打分，HOT/WARM/SKIP 三档路由 |
| `skills/visual-qa-loop/SKILL.md` | 视觉闭环与音视频技能：双视口（1440x900 / 390x844）视觉 QA、Nano Banana 3 静帧 + Veo 3.1 锁首帧视频 |

## 安装位置

- `AGENTS.md`：全局或项目根目录（每个项目 AGENTS.md 严格 <50 行，SOP 放技能）
- `hooks.json`：`~/.gemini/config/hooks.json`（全局）或项目内 `.agents/hooks.json`
- `scripts/`：与 hooks.json 同级的工作区根目录下 `scripts/`（hooks.json 中以相对路径 `scripts/pre-tool-guard.ps1`、`scripts/post-tool-guard.ps1` 引用，Windows PowerShell 执行）
- `skills/`：全局技能目录，或项目内 `.agents/skills/<skill-name>/`（项目专属 references 放各自技能目录内，不放全局技能）

## 前置条件

- Google AI Pro 订阅（Gemini 4 Neon 等模型路由）
- `decision-triage` 与 Veo 3.1 视频需要 Google AI Studio 的 `GEMINI_API_KEY` 环境变量（与 Google AI Pro 分开计费）；未配置时按技能内 fallback 处理
- Hook 脚本为 Windows PowerShell（`.ps1`），通过 stdin/stdout JSON 通信，拦截时 exit 0 返回 `{"decision": "deny", "reason": "..."}`

## 安全说明

- 本包不含任何真实 API Key 或私钥；脚本中出现的 `AIza...` 与 `PRIVATE KEY` 仅为检测用正则模式。
- 默认 Draft-Only：不自动发送邮件/私信/短信，不直推 main/master，不硬编码密钥。
