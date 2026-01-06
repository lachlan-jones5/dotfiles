# Setup Guide: Using This Dotfiles Repository

## Quick Start

### On Your First Machine (Where You Created the Config)

```bash
# 1. Create a GitHub repository
# Go to https://github.com/new
# Create a repo named "dotfiles"

# 2. Initialize git in the dotfiles directory
cd ~/.dotfiles  # or wherever you cloned it
git init
git add .
git commit -m "Initial commit: OpenCode Planner-Sisyphus setup"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/dotfiles.git
git push -u origin main
```

### On Other Machines

```bash
# 1. Clone the repo
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/.dotfiles

# 2. Run the install script
bash ~/.dotfiles/install.sh

# 3. Verify installation
cat ~/.config/opencode/oh-my-opencode.json

# 4. Restart OpenCode (if running)
```

## File Structure

```
~/.dotfiles/
├── config/
│   ├── oh-my-opencode.json      ← Your agent configuration
│   ├── opencode.json            ← OpenCode plugin setup
│   └── claude/                  ← Optional Claude Code configs
├── install.sh                   ← Auto-install script
└── README.md                    ← This file
```

## Installation Paths

The script installs to:

| File | Installs To |
|------|------------|
| `config/oh-my-opencode.json` | `~/.config/opencode/oh-my-opencode.json` |
| `config/opencode.json` | `~/.config/opencode/opencode.json` |
| `config/claude/*` | `~/.claude/*` |

## Platform Differences

The `install.sh` script handles:
- ✅ macOS: `~/.config/opencode/`
- ✅ Linux: `~/.config/opencode/`
- ✅ Windows (WSL): `~/.config/opencode/`
- ⚠️ Windows (native): `%APPDATA%/opencode/`

## Customizing Your Setup

### Adding New Agent Prompts

Edit `config/oh-my-opencode.json`:

```json
{
  "agents": {
    "Sisyphus": {
      "model": "github-copilot/claude-haiku-4.5",
      "prompt": "Your custom prompt here..."
    }
  }
}
```

Then commit and push:

```bash
cd ~/.dotfiles
git add config/oh-my-opencode.json
git commit -m "feat: customize Sisyphus prompt"
git push
```

### Adding Claude Code Commands

Create a command file:

```bash
mkdir -p ~/.dotfiles/config/claude/commands
cat > ~/.dotfiles/config/claude/commands/my-command.md << 'EOF'
---
name: my-command
description: Does something cool
---

Instructions for the command...
EOF

git add config/claude/commands/my-command.md
git commit -m "feat: add my-command"
git push
```

Then run `install.sh` on other machines to sync.

## Updating Configs

### Update on One Machine

```bash
# Make changes to any config file
nano ~/.dotfiles/config/oh-my-opencode.json

# Commit and push
cd ~/.dotfiles
git add .
git commit -m "Update: change agent models"
git push
```

### Sync to All Other Machines

```bash
cd ~/.dotfiles
git pull
./install.sh
```

## Troubleshooting

### "Config didn't update after install.sh"

OpenCode caches configs. Restart OpenCode:

```bash
# Quit OpenCode completely
# Restart it fresh
# Test with: @Planner-Sisyphus "test"
```

### "install.sh permission denied"

Make the script executable:

```bash
chmod +x ~/.dotfiles/install.sh
```

### "Wrong config directory on Windows"

Windows PowerShell alternative:

```powershell
$ConfigDir = "$env:APPDATA\opencode"
Copy-Item "~\.dotfiles\config\*" "$ConfigDir\" -Recurse
```

## What NOT to Commit

**Never push these:**
- API keys, tokens, credentials
- Personal authentication files
- Machine-specific paths or settings
- Sensitive project data

Use `.gitignore` to exclude them:

```bash
echo "*.local.json" >> .gitignore
git add .gitignore
git commit -m "Add local secrets to gitignore"
```

## Integration with Team Dotfiles

You can **merge this with other dotfiles** if you have them:

```bash
# If you already have a dotfiles repo
cd ~/my-dotfiles
git subtree add --prefix=opencode https://github.com/YOUR_USERNAME/dotfiles.git main --squash
```

Or copy individual configs manually.

## Advanced: Conditional Configs

Want different settings on different machines?

Create a `~/.dotfiles/install-local.sh` for machine-specific overrides:

```bash
#!/bin/bash
source ~/.dotfiles/install.sh

if [[ $(hostname) == "work-laptop" ]]; then
    cp ~/.dotfiles/config/work/oh-my-opencode.json ~/.config/opencode/oh-my-opencode.json
elif [[ $(hostname) == "personal-pc" ]]; then
    cp ~/.dotfiles/config/personal/oh-my-opencode.json ~/.config/opencode/oh-my-opencode.json
fi
```

## Next Steps

1. ✅ Create GitHub repository: `https://github.com/new`
2. ✅ Push this dotfiles repo to GitHub
3. ✅ Clone on other machines
4. ✅ Run `install.sh`
5. ✅ Start using `@Planner-Sisyphus`

## Questions?

Check the main README.md for usage examples and agent documentation.

Happy coding! 🚀
