#!/bin/bash

# ============================================
# Claude Skills Collection - Installer
# ============================================
# Installs 67+ AI agent skills for:
# - Claude Code
# - VS Code (GitHub Copilot)
# - Cursor
# - Gemini CLI
# ============================================

set -e

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Logging functions
info() { echo -e "${BLUE}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARNING]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; }

# Script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_DIR="$SCRIPT_DIR/skills"

# Platform directories
CLAUDE_DIR="$HOME/.claude"
VSCODE_DIR="$HOME/.github"
COPILOT_DIR="$HOME/.copilot"
CURSOR_DIR="$HOME/.cursor"
GEMINI_DIR="$HOME/.gemini"
BASE_DIR="$HOME/.agents"

# Flags
INSTALL_CLAUDE=false
INSTALL_VSCODE=false
INSTALL_CURSOR=false
INSTALL_GEMINI=false
INSTALL_ALL=false
DRY_RUN=false

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --all|-a)
            INSTALL_ALL=true
            shift
            ;;
        --claude|-c)
            INSTALL_CLAUDE=true
            shift
            ;;
        --vscode|-v)
            INSTALL_VSCODE=true
            shift
            ;;
        --cursor)
            INSTALL_CURSOR=true
            shift
            ;;
        --gemini|-g)
            INSTALL_GEMINI=true
            shift
            ;;
        --dry-run)
            DRY_RUN=true
            shift
            ;;
        --help|-h)
            echo "Usage: $0 [OPTIONS]"
            echo ""
            echo "Options:"
            echo "  --all, -a      Install for all platforms"
            echo "  --claude, -c   Install for Claude Code"
            echo "  --vscode, -v   Install for VS Code (GitHub Copilot)"
            echo "  --cursor       Install for Cursor"
            echo "  --gemini, -g   Install for Gemini CLI"
            echo "  --dry-run      Show what would be installed"
            echo "  --help, -h     Show this help"
            exit 0
            ;;
        *)
            error "Unknown option: $1"
            exit 1
            ;;
    esac
done

# Default to all if no platform specified
if ! $INSTALL_CLAUDE && ! $INSTALL_VSCODE && ! $INSTALL_CURSOR && ! $INSTALL_GEMINI && ! $INSTALL_ALL; then
    INSTALL_ALL=true
fi

if $INSTALL_ALL; then
    INSTALL_CLAUDE=true
    INSTALL_VSCODE=true
    INSTALL_CURSOR=true
    INSTALL_GEMINI=true
fi

echo "========================================"
echo "  Claude Skills Collection - Installer"
echo "========================================"
echo ""

# Check if skills directory exists
if [ ! -d "$SKILLS_DIR" ]; then
    error "Skills directory not found: $SKILLS_DIR"
    exit 1
fi

# Count skills
SKILL_COUNT=$(find "$SKILLS_DIR" -mindepth 1 -maxdepth 1 -type d | wc -l)
info "Found $SKILL_COUNT skills to install"

# Install base (always)
install_base() {
    info "Installing base skills to $BASE_DIR..."

    if $DRY_RUN; then
        info "[DRY-RUN] Would copy skills to $BASE_DIR/skills"
        return
    fi

    mkdir -p "$BASE_DIR/skills"
    cp -r "$SKILLS_DIR"/* "$BASE_DIR/skills/"
    success "Base installed: $BASE_DIR/skills ($SKILL_COUNT skills)"
}

# Install for Claude Code
install_claude() {
    info "Installing for Claude Code..."

    if $DRY_RUN; then
        info "[DRY-RUN] Would copy skills to $CLAUDE_DIR/skills"
        return
    fi

    mkdir -p "$CLAUDE_DIR/skills"
    cp -r "$SKILLS_DIR"/* "$CLAUDE_DIR/skills/"
    success "Claude Code installed: $CLAUDE_DIR/skills"
}

# Install for VS Code
install_vscode() {
    info "Installing for VS Code (GitHub Copilot)..."

    if $DRY_RUN; then
        info "[DRY-RUN] Would copy skills to $VSCODE_DIR/skills"
        return
    fi

    mkdir -p "$VSCODE_DIR/skills"
    mkdir -p "$COPILOT_DIR/instructions"
    cp -r "$SKILLS_DIR"/* "$VSCODE_DIR/skills/"
    success "VS Code installed: $VSCODE_DIR/skills"
}

# Install for Cursor
install_cursor() {
    info "Installing for Cursor..."

    if $DRY_RUN; then
        info "[DRY-RUN] Would copy skills to $CURSOR_DIR/skills"
        return
    fi

    mkdir -p "$CURSOR_DIR/skills"
    cp -r "$SKILLS_DIR"/* "$CURSOR_DIR/skills/"
    success "Cursor installed: $CURSOR_DIR/skills"
}

# Install for Gemini CLI
install_gemini() {
    info "Installing for Gemini CLI..."

    if $DRY_RUN; then
        info "[DRY-RUN] Would copy skills to $GEMINI_DIR/skills"
        return
    fi

    mkdir -p "$GEMINI_DIR/skills"
    cp -r "$SKILLS_DIR"/* "$GEMINI_DIR/skills/"
    success "Gemini CLI installed: $GEMINI_DIR/skills"
}

# Run installations
install_base

if $INSTALL_CLAUDE; then
    install_claude
fi

if $INSTALL_VSCODE; then
    install_vscode
fi

if $INSTALL_CURSOR; then
    install_cursor
fi

if $INSTALL_GEMINI; then
    install_gemini
fi

echo ""
echo "========================================"
echo "  Installation Summary"
echo "========================================"
echo ""
success "Total skills installed: $SKILL_COUNT"
echo ""
info "Platforms:"
$INSTALL_CLAUDE && echo "  ✓ Claude Code: $CLAUDE_DIR/skills"
$INSTALL_VSCODE && echo "  ✓ VS Code: $VSCODE_DIR/skills"
$INSTALL_CURSOR && echo "  ✓ Cursor: $CURSOR_DIR/skills"
$INSTALL_GEMINI && echo "  ✓ Gemini CLI: $GEMINI_DIR/skills"
echo ""
info "Base: $BASE_DIR/skills"
echo ""
echo "========================================"
echo ""

# List some skills
info "Sample skills available:"
ls "$SKILLS_DIR" | head -10 | while read skill; do
    echo "  - $skill"
done
echo "  ... and $(($SKILL_COUNT - 10)) more"

echo ""
success "Installation complete!"
echo ""
echo "Usage:"
echo "  Claude Code: /skill-name (e.g., /brainstorming)"
echo "  Other IDEs: Reference skills in prompts"
echo ""
echo "Uninstall:"
echo "  rm -rf $BASE_DIR/skills"
echo "  rm -rf $CLAUDE_DIR/skills"
echo "  rm -rf $VSCODE_DIR/skills"
echo "  rm -rf $CURSOR_DIR/skills"
echo "  rm -rf $GEMINI_DIR/skills"
