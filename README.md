# 狗头军师 · Jev 判断版（goutoujunshi-jev）

把「狗头军师」的恋爱军师内核和「Jev 聊天助手」的判断层拼成一个 skill：**先判断，再说话。**

原版狗头军师拿到一句原话就进入分析、直接给话术；原版 Jev 只判断不说话、把写句子的活交给另一层。这个版本保留了狗头军师的情绪承接、关系分析、知识库和话术库，在它前面插一层 Jev 式判定：**这条消息什么意图、回错代价几分、现在该不该回**。判断成立后才开始写句子，写完还要回到判断标准上排一次序。

## 它解决什么问题

- 用户急着回消息的时候，最先崩的往往不是措辞，是判断：把试探当闲聊、把不满当提问、把降温当欲擒故纵。
- 直接生成话术，容易给出「看起来很会说但会踩雷」的句子；先判断再生成，句子才有靶子。
- 三组候选（稳健 / 会撩 / 抽离）覆盖三种投入档位，比一次给十条更好选。

## 目录结构

```text
goutoujunshi-jev/
├── SKILL.md                        # 入口：六步流程 + 输出模板
├── references/
│   ├── judge/
│   │   ├── 00-Jev判断层.md          # 八类意图、风险 0–9、上下文修正、该不该现在回
│   │   └── 01-候选回复生成与排序.md  # 三组话术、去 AI 味、回审排序、后续分支
│   ├── knowledge/                  # 沿用狗头军师的 20 份知识库（脚本拉取）
│   └── practical/                  # 沿用狗头军师的实用话术指南（脚本拉取）
├── scripts/
│   ├── fetch-knowledge.sh
│   └── fetch-knowledge.ps1
├── LICENSE                         # 上游 MIT 许可（原样保留）
└── NOTICE                          # 来源与署名
```

新增的只有 `references/judge/` 两份和重写的 `SKILL.md`；`knowledge/`、`practical/` 原样继承上游，保证深度不打折。

这两个目录约 300 KB，仓库里不预置，用一条命令拉取（脚本从上游 tarball 取；不拉也能用，只是少了深度资料）。

## 安装

**Codex / Claude Code**：把整个 `goutoujunshi-jev` 目录放进 skills 目录，再拉一次知识库。

```bash
# 1. 放进 skills 目录
git clone https://github.com/Wio257/goutoujunshi-jev ~/.claude/skills/goutoujunshi-jev      # Claude Code
# 或 ~/.codex/skills/goutoujunshi-jev                                                        # Codex

# 2. 拉取可选深度知识库
bash ~/.claude/skills/goutoujunshi-jev/scripts/fetch-knowledge.sh
```

Windows 上对应 `C:\Users\<你>\.claude\skills\goutoujunshi-jev\`，拉知识库用 `powershell -ExecutionPolicy Bypass -File scripts\fetch-knowledge.ps1`。

放好后直接说需求即可，例如「她刚回我『随便你』，我该怎么接」。也可以显式点名：`用 goutoujunshi-jev 看这段聊天`。

## 怎么用

**只要一句回复**：贴原话，得到一条可复制成品 + 发送时机 + 后续分支，判断压到三行以内。

**要看完整分析**：贴一段聊天记录，得到判断（意图/风险/建议）、情绪、事实三段、结论、三组候选、下一步观察窗口。

**要先判不用回**：问「这句要不要现在回」，只走判断层，不生成任何句子。

判断层长这样：

```text
【判断】意图：5 不满（0.7）/ 6 要解释（0.3）｜风险 6/9 黄｜建议：稍后回，20 分钟内
     依据：「你每次都这样」是在要态度，不是问事实
```

## 和上游的差别

| | 原版狗头军师 | 原版 Jev 助手 | 本版 |
| --- | --- | --- | --- |
| 判断 | 融在分析里 | 独立一层，只出意图 + 风险 | 独立成第 1 步，先出判断再说话 |
| 话术 | 稳健 / 会撩 / 强势 | 十四种话术分组 | 稳健 / 会撩 / 抽离，三档投入 |
| 排序 | 无 | 本地模型排序候选 | 用判断标准回审，标踩雷点 |
| 读屏 | 无 | 截屏 + OCR | **不读屏**，只处理用户贴进来的内容 |
| 场景 | 恋爱为主 | 职场为主 | 恋爱为主，兼顾职场与日常人际 |

意图分类做了关系语境的改写：Jev 原版的职场八类（派活/催进度/问进度/批评/要解释/闲聊/约会议/夸奖）在亲密关系里对应的其实是另一组（求情绪价值/试探/邀约/回避/不满/澄清/示好/闲聊），风险 0–9 的含义也从「工作出错」改成「这句话回错的代价」。

## 边界

- 不读屏、不导出、不解密任何聊天软件数据，只处理用户主动贴进来的文字或截图。
- 不替用户发送，不模拟对方（演练模式除外），不保证某句话有效。
- 风险分是估计值，不是安全认证；出现威胁、控制、跟踪、自伤信号一律先处理安全。
- 不提供 PUA、服从测试、煤气灯、跟踪等操控方案。

## 来源与许可

MIT。基于两个上游项目整合，分发时请保留 `LICENSE` 与 `NOTICE`：

- [shengjidaguai-china/goutoujunshi](https://github.com/shengjidaguai-china/goutoujunshi) — 狗头军师，恋爱军师内核、知识库与实用话术指南（MIT, © 2026 powerycy）
- [jev-chat/jev-chat-jarvis-mac](https://github.com/jev-chat/jev-chat-jarvis-mac) — Jev 聊天助手，「先判意图与风险、再给候选」的双层设计与话术分组思路（MIT, © 2026 eatmoreduck 与 jev-chat 贡献者）

本项目为独立整合，与上述作者无隶属关系，不使用其名称暗示由原作者出品或背书。