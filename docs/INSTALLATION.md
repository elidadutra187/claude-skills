# Installation Guide

## Prerequisites

- Git
- Bash (Git Bash on Windows)
- One of the supported platforms:
  - Claude Code
  - VS Code with GitHub Copilot
  - Cursor
  - Gemini CLI

## Quick Install

### Clone and Install

```bash
git clone https://github.com/elidadutra187/claude-skills.git
cd claude-skills
./install.sh --all
```

### Platform-Specific Installation

```bash
# Claude Code only
./install.sh --claude

# VS Code (GitHub Copilot)
./install.sh --vscode

# Cursor
./install.sh --cursor

# Gemini CLI
./install.sh --gemini

# Multiple platforms
./install.sh --claude --vscode
```

### Dry Run (Preview)

```bash
./install.sh --all --dry-run
```

## Installation Directories

| Platform | Directory |
|----------|-----------|
| Base (all) | `~/.agents/skills/` |
| Claude Code | `~/.claude/skills/` |
| VS Code | `~/.github/skills/` |
| Cursor | `~/.cursor/skills/` |
| Gemini CLI | `~/.gemini/skills/` |

## Manual Installation

If you prefer manual installation:

1. Copy the `skills/` folder to your platform's directory
2. Restart your AI assistant

Example for Claude Code:

```bash
mkdir -p ~/.claude/skills
cp -r skills/* ~/.claude/skills/
```

## Verification

After installation, verify skills are available:

```bash
# Check Claude Code
ls ~/.claude/skills/

# Check VS Code
ls ~/.github/skills/

# Check skill count
ls ~/.claude/skills/ | wc -l
# Should show: 67
```

## Uninstallation

```bash
# Remove all installations
rm -rf ~/.agents/skills
rm -rf ~/.claude/skills
rm -rf ~/.github/skills
rm -rf ~/.cursor/skills
rm -rf ~/.gemini/skills
```

## Troubleshooting

### Permission Denied

```bash
chmod +x install.sh
./install.sh --all
```

### Skills Not Showing

1. Restart your AI assistant
2. Verify the skills directory exists
3. Check file permissions

### Windows Users

Use Git Bash to run the installer:

```bash
# In Git Bash
cd /c/path/to/claude-skills
./install.sh --all
```

## Updating

To update to the latest skills:

```bash
cd claude-skills
git pull
./install.sh --all
```

This will overwrite existing skills with the latest versions.
