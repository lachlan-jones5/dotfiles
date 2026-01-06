# Dotfiles Directory Structure

```
dotfiles/
├── README.md                          # This file - setup instructions
├── install.sh                         # Installation script (cross-platform)
├── .gitignore                         # Files to exclude from git
└── config/
    ├── oh-my-opencode.json            # Oh-My-OpenCode agent configuration
    ├── opencode.json                  # OpenCode core configuration
    └── claude/                        # (Optional) Claude Code configurations
        ├── settings.json              # Claude Code hooks & settings
        ├── commands/                  # Custom slash commands
        ├── skills/                    # Custom skills with SKILL.md files
        └── agents/                    # Custom agent definitions
```

## What Each File Does

### Core Configs
- **oh-my-opencode.json**: Defines your agent setup (Planner-Sisyphus, Sisyphus, sub-agents)
- **opencode.json**: Minimal OpenCode config to load the oh-my-opencode plugin

### Claude Code Configs (Optional)
- **settings.json**: Hooks for pre/post tool execution, user prompt handling
- **commands/**: Directory for custom slash commands (*.md files)
- **skills/**: Directory for custom skills with step-by-step guides (SKILL.md)
- **agents/**: Directory for custom agent definitions (*.md files)

## To Add New Configurations

1. Create the file in this repo
2. Run `git add` and `git commit`
3. Push to GitHub
4. On other machines, run `./install.sh` to sync

## Notes

- Don't commit sensitive files (API keys, credentials, tokens)
- The install script creates directories automatically
- Configs are overwritten on each install (so keep backups if you have manual changes)
