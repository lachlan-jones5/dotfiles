#!/bin/bash

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}Installing OpenCode Configuration...${NC}"

# Detect OS and set config directory
if [[ "$OSTYPE" == "darwin"* ]]; then
    CONFIG_DIR="$HOME/.config/opencode"
    CLAUDE_DIR="$HOME/.claude"
elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    CONFIG_DIR="$HOME/.config/opencode"
    CLAUDE_DIR="$HOME/.claude"
elif [[ "$OSTYPE" == "msys" ]] || [[ "$OSTYPE" == "cygwin" ]]; then
    CONFIG_DIR="$APPDATA/opencode"
    CLAUDE_DIR="$HOME/.claude"
else
    echo -e "${RED}Unsupported OS: $OSTYPE${NC}"
    exit 1
fi

# Create directories if they don't exist
mkdir -p "$CONFIG_DIR"
mkdir -p "$CLAUDE_DIR"

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Install OpenCode configurations
echo -e "${YELLOW}Installing OpenCode configs...${NC}"

if [ -f "$SCRIPT_DIR/config/oh-my-opencode.json" ]; then
    cp "$SCRIPT_DIR/config/oh-my-opencode.json" "$CONFIG_DIR/oh-my-opencode.json"
    echo -e "${GREEN}✓ Installed oh-my-opencode.json${NC}"
else
    echo -e "${YELLOW}⚠ oh-my-opencode.json not found, skipping${NC}"
fi

if [ -f "$SCRIPT_DIR/config/opencode.json" ]; then
    cp "$SCRIPT_DIR/config/opencode.json" "$CONFIG_DIR/opencode.json"
    echo -e "${GREEN}✓ Installed opencode.json${NC}"
else
    echo -e "${YELLOW}⚠ opencode.json not found, skipping${NC}"
fi

# Install Claude Code configurations
if [ -d "$SCRIPT_DIR/config/claude" ]; then
    echo -e "${YELLOW}Installing Claude Code configs...${NC}"
    
    # Copy settings if present
    if [ -f "$SCRIPT_DIR/config/claude/settings.json" ]; then
        cp "$SCRIPT_DIR/config/claude/settings.json" "$CLAUDE_DIR/settings.json"
        echo -e "${GREEN}✓ Installed Claude Code settings${NC}"
    fi
    
    # Copy commands if present
    if [ -d "$SCRIPT_DIR/config/claude/commands" ]; then
        mkdir -p "$CLAUDE_DIR/commands"
        cp -r "$SCRIPT_DIR/config/claude/commands"/* "$CLAUDE_DIR/commands/" 2>/dev/null || true
        echo -e "${GREEN}✓ Installed Claude Code commands${NC}"
    fi
    
    # Copy skills if present
    if [ -d "$SCRIPT_DIR/config/claude/skills" ]; then
        mkdir -p "$CLAUDE_DIR/skills"
        cp -r "$SCRIPT_DIR/config/claude/skills"/* "$CLAUDE_DIR/skills/" 2>/dev/null || true
        echo -e "${GREEN}✓ Installed Claude Code skills${NC}"
    fi
    
    # Copy agents if present
    if [ -d "$SCRIPT_DIR/config/claude/agents" ]; then
        mkdir -p "$CLAUDE_DIR/agents"
        cp -r "$SCRIPT_DIR/config/claude/agents"/* "$CLAUDE_DIR/agents/" 2>/dev/null || true
        echo -e "${GREEN}✓ Installed Claude Code agents${NC}"
    fi
fi

echo -e "${GREEN}✓ Installation complete!${NC}"
echo ""
echo -e "${YELLOW}Next steps:${NC}"
echo "1. Verify the installation: cat $CONFIG_DIR/oh-my-opencode.json"
echo "2. Restart your OpenCode session"
echo "3. Try: @Planner-Sisyphus <your task>"
echo ""
echo -e "${GREEN}Happy coding! 🚀${NC}"
