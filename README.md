# Onti

Onti 是一个帮助项目整理文档、追溯决策和改善交接的 Agent Skill。它从一次具体任务出发，沿用项目已有的指引和检查，帮接手人找到当前有效的约定、关键取舍的理由和验证办法。

## 快速开始

将整个 [`skills/onti/`](skills/onti/) 目录复制到目标项目的 Skill 目录，保留其中的 `references/` 和 `assets/`。

以 [Codex](https://developers.openai.com/codex/skills/) 为例，在本仓库根目录运行以下命令，将第一行的路径换成目标项目的实际路径。目标位置已有同名 Skill 时，命令会停止，方便先核对本地修改。

```sh
project="/path/to/your/project"
test -d "$project" &&
  mkdir -p "$project/.agents/skills" &&
  test ! -e "$project/.agents/skills/onti" &&
  test ! -L "$project/.agents/skills/onti" &&
  cp -R skills/onti "$project/.agents/skills/onti"
```

在目标项目中打开新会话，直接描述任务，也可以用 `$onti` 指定。比如先试一次只读检查。

> $onti 上次改了需求，却漏改了验收清单。请沿着当时的决定查一遍，告诉我哪里容易漏、现有检查能不能发现。先别改文件。

## 什么时候用

| 任务 | 可以这样问 |
| --- | --- |
| [新项目起步](skills/onti/assets/templates/README.md) | 帮我写第一份项目说明，把已定范围、待讨论的问题和一个验收例子分开。 |
| [接手已有项目](skills/onti/references/onboarding.md) | 下周换人接手。只看现有资料，下一位从哪里开始？哪一步还得问原作者？ |
| [核对需求变更](skills/onti/references/consistency.md) | 这次只改导出，预览保持原样。帮我核对两边的规则、实现和验收。 |
| [复盘反复漏改](skills/onti/references/review.md) | 手册已经写了这条规则，为什么换人后还会漏掉？ |
| [改进协作指引](skills/onti/references/governance.md) | 把这次返工的教训补进团队已有的发布指引，保留内部预览的例外。 |

只做咨询或评估时，Onti 保持只读。要求修改时，按项目已经确认的决定和授权范围处理。项目已有办法够用，就沿用原流程。

## 维护 Skill

[SKILL.md](skills/onti/SKILL.md) 是入口。[专项指引](skills/onti/references/) 按任务选读，[文档示例](skills/onti/assets/templates/) 可按需取用。

从真实的交接问题中提炼可复用的做法。项目特有的规则和工具操作留在各自项目里。修改后，把整个目录复制到一个干净项目，用原来的漏改场景和一个有效例外复查，确认新会话能发现问题，也能保留例外。
