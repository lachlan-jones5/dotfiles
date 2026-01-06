# My OpenCode Dotfiles

Personal dotfiles for OpenCode configuration with Planner-Sisyphus agent setup.

## Setup

### Quick Install (One-liner)

```bash
bash <(curl -s https://raw.githubusercontent.com/YOUR_USERNAME/dotfiles/main/install.sh)
```

### Manual Install

```bash
# Clone the repo
git clone https://github.com/YOUR_USERNAME/dotfiles.git ~/.dotfiles
cd ~/.dotfiles

# Run the install script
./install.sh
```

## What Gets Installed

- ✅ `~/.config/opencode/oh-my-opencode.json` - Agent configuration with Planner-Sisyphus
- ✅ `~/.config/opencode/opencode.json` - OpenCode core configuration
- ✅ `~/.claude/` - Claude Code settings, commands, skills, agents (if present)

## Configuration Details

### Planner-Sisyphus Setup

- **Planner Agent**: Claude Sonnet 4.5 (premium, for planning only)
- **Executor Agent**: Claude Haiku 4.5 (budget, for implementation)
- **Sub-agents**: Grok, GPT-5-mini, Haiku, Gemini Flash (all budget models)

### Usage

**Complex tasks requiring planning:**
```
@Planner-Sisyphus Build a REST API for user management
# or
ultraplan Build a REST API for user management
```

**Simple tasks (no planning):**
```
Commit these changes
Fix this typo
```

## Customization

Edit the config files in this repo before installing:
- `config/oh-my-opencode.json` - Agent models and prompts
- `config/opencode.json` - OpenCode core settings
- `config/claude/` - Custom Claude Code hooks and commands

## Updating

To update your system with new configs:

```bash
cd ~/.dotfiles
git pull
./install.sh
```

## Platform Support

- ✅ macOS
- ✅ Linux
- ✅ Windows (with WSL)

## Requirements

- OpenCode 1.0.150 or higher
- oh-my-opencode plugin installed
- GitHub Copilot subscription (or Claude/ChatGPT subscriptions)

## License

MIT (or choose your preferred license)

## Notes

- Never commit sensitive files (API keys, credentials)
- Config is version-controlled for reproducibility
- Tested on: [list your machines here]

## Support

For issues or questions, create an issue in this repository.
