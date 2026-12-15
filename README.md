# Onti

Onti 是一个帮助项目整理文档、追溯决策和改善交接的 Agent Skill。它从一次具体任务出发，沿用项目已有的指引和检查，帮接手人找到当前有效的约定、关键取舍的理由和验证办法。

## 一条命令全局安装

如果你的 [GitHub CLI](https://cli.github.com/) 支持 [`gh skill install`](https://cli.github.com/manual/gh_skill_install)，在任意目录运行下面的命令即可。只安装了 Git 的用户可以[直接链接源码](#用-git-安装或参与开发)。

```sh
gh skill install ningyf/onti onti --agent codex --scope user
```

Onti 会安装到 `~/.agents/skills/onti`。[Codex 用户级安装](https://developers.openai.com/codex/skills/#where-to-save-skills)对当前用户的所有项目生效，无需改动项目仓库。各项目的规则和决策仍留在项目里。

在任意项目里新开 Codex 会话，输入 `$onti` 试一次只读检查。日常使用时也可以直接描述任务，由 Codex 按需选择 Skill。

> $onti 上次改了需求，却漏改了验收清单。请沿着当时的决定查一遍，告诉我哪里容易漏、现有检查能不能发现。先别改文件。

如果找不到 Onti，用 `gh skill list --agent codex --scope user` 检查安装结果，必要时重启 Codex。以后可用 GitHub CLI [检查并更新](https://cli.github.com/manual/gh_skill_update)这个用户目录里的 Onti。

```sh
gh skill update onti --dir "$HOME/.agents/skills"
```

### 用 Git 安装或参与开发

macOS 和 Linux 用户也可以直接链接源码，无需 GitHub CLI。两种安装方式任选一种。已有源码时，在仓库根目录执行 `sh install.sh` 即可。首次下载并安装可用下面这一行。

```sh
git clone https://github.com/ningyf/onti.git "$HOME/.local/share/onti" && sh "$HOME/.local/share/onti/install.sh"
```

[`install.sh`](install.sh) 会将本地的 [`skills/onti/`](skills/onti/) 软链接到同一个用户目录。再次运行脚本会保留已有链接，遇到其他同名文件、目录或链接时会停止。

- **更新**　保留源码目录，在该仓库运行 `git pull --ff-only`。
- **取消链接**　确认链接指向此仓库后，运行 `unlink "$HOME/.agents/skills/onti"`。源码会保留。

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

从真实的交接问题中提炼可复用的做法。项目特有的规则和工具操作留在各自项目里。修改后，在没有项目级 Onti 副本的项目中新开会话，用原来的漏改场景和一个有效例外复查，确认全局安装的版本能发现问题，也能保留例外。
