# Pumpkin

CLI tools for inspecting Claude Code internals.

## claude-tasks

View background task outputs that Claude Code truncates.

```bash
claude-tasks                    # list all tasks across sessions
claude-tasks <id>               # show full output of a task
claude-tasks -f <id>            # follow/tail a running task
claude-tasks -l                 # only tasks for current directory
```

## Install

```bash
git clone https://github.com/TravisGibbs/pumpkin.git
cd pumpkin && ./install.sh
```
