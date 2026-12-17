# 程序开发的 Skill 选择

主 Agent 在澄清需求和制定计划前，根据当前工作选择方法。主 Agent 自行处理、仅做规划或明确禁止委派时也执行选择。任务从调查转入实现或审查时，按新阶段重新选择。

## 选择方法

表中短名均指 `mattpocock-skills` 插件下的 Skill，例如 `mattpocock-skills:tdd`。从当前可用目录定位并读取匹配的 SKILL.md，应用与分工相关的步骤。按工作内容选择，角色只提示由谁执行。

| 工作内容 | 负责方 | Matt 方法 |
|---|---|---|
| 需求或方案存在影响实施的决策点 | 主 Agent | `grilling`，先从现有资料排除可自行回答的问题，再集中确认剩余疑点 |
| 设计或重构接口、模块边界 | architect、developer | `codebase-design` |
| 澄清领域术语、调整领域模型 | architect | `domain-modeling` |
| 梳理现有实现和调用链 | explorer | 直接按探索角色工作，涉及边界分析时用 `codebase-design` |
| 设计验证性原型 | architect、developer | `prototype`，明确原型需要回答的问题 |
| 定位故障或性能回归 | debugger | `diagnosing-bugs` |
| 实现功能、修复行为、设计回归测试 | developer、tester | `tdd`，围绕可观察行为逐项设计用例和实现 |
| 评审代码差异 | 主 Agent、reviewer | `code-review`，分别检查项目规范和需求符合性 |
| 查证技术资料、版本及 API 行为 | researcher | `research`，优先核对原始来源 |
| 撰写 Skill、AGENTS.md 等给 Agent 阅读的指令 | 主 Agent，正式指令文档可由 writer 撰写 | `writing-for-agents` |
| 用户需要 PR 正文或交互式人工操作向导 | 主 Agent | 分别使用 `pr` 或 `wizard`，保持 writer 的正式文档职责 |

## 与 Felix 协作

- 主 Agent 在派发时给出选中的完整 Skill 名、可访问路径、适用步骤和执行限制。子 Agent 读取并应用自己的部分。必要时传递相关方法摘要。只加载当前阶段适用的方法，普通正式文档遵循 writer 规则。
- 所有分发由主 Agent 统一安排。审查需要并行时，将规范和需求两个角度分给独立 reviewer。已分配的 researcher 直接完成调研。子 Agent 遇到需要再分发或询问用户的步骤，交回主 Agent 处理。
- 遵守当前验证模式。人工验证时先设计可观察的用例和预期，按授权编写测试与实现，向用户提供验证步骤。不得代跑测试或声称已经观察到失败、通过。默认自动验证时在授权范围内执行测试先行的迭代，记录真实结果。部署验收交给用户，专业 Skill 不扩大执行范围。
- 只生成当前任务要求的交付物。额外调研文件、术语表、决策记录、工单、PR 发布和外部操作均须在用户授权范围内。
- 无匹配方法时直接按 Felix 角色处理。匹配的 Skill 缺失、不可读或仅支持用户点名时，说明限制并继续可完成的工作，不自行安装、伪称使用或扩大任务范围。
