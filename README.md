# Claude Skills Collection

<p align="center">
  <img src="https://img.shields.io/badge/skills-67+-8A2BE2?style=for-the-badge&logo=anthropic&logoColor=white" alt="Skills">
  <img src="https://img.shields.io/badge/Claude-Code-FF6B35?style=for-the-badge&logo=anthropic&logoColor=white" alt="Claude Code">
</p>

<p align="center">
  <strong>Comprehensive library of AI agent skills for Claude Code, Cursor, VS Code Copilot, and Gemini CLI</strong>
</p>

<p align="center">
  <a href="#installation">Installation</a> •
  <a href="#skills-catalog">Skills Catalog</a> •
  <a href="#usage">Usage</a> •
  <a href="#contributing">Contributing</a>
</p>

---

## Attribution and reuse

This is a curated collection, not a claim that all included instructions were
authored by Élida Dutra. [The provenance inventory](PROVENANCE.md) preserves
declared authors/origins and records unresolved license differences. The root
MIT notice does not override the 49 files marked UNLICENSED or grant permission
for files without a clear applicable notice. Verify the exact upstream version
and license before redistributing individual skills. No blanket production or
cross-platform certification is implied.

## Overview

A curated collection of **67+ specialized skills** that enhance AI coding assistants with domain-specific knowledge and workflows. Each skill provides structured instructions that improve code quality, development speed, and consistency.

```python
class SkillsLibrary:
    def __init__(self):
        self.total_skills = 67
        self.categories = [
            "ABP Framework",
            ".NET & Backend",
            "Code Quality & Review",
            "Development Workflows",
            "Database & SQL",
            "Token Optimization"
        ]
        self.platforms = ["Claude Code", "Cursor", "VS Code", "Gemini CLI"]

    def mission(self):
        return "Supercharge AI assistants with expert-level domain knowledge"
```

---

## Installation

Requires Python 3.10+ (3.12+ recommended for Windows junction detection).
Start with `python scripts/install.py --all --dry-run`. Installing with `--all`
copies the base and selected platform folders, never merges existing skills and
refuses all copies if any destination collides. Back up/reconcile older versions
manually. Existing configuration and unrelated skills are preserved. Source and
target symlinks/junctions are rejected where detectable. This does not defend
against a malicious process running as the same user.

The Bash entry point forwards to the same Python installer. With no platform
flag it shows help and changes nothing. No auto-download or model API is used.
For removal, inspect and remove only the individual folders this installer
created; never delete the entire shared platform skills directory.

### Quick Install (All Platforms)

```bash
git clone https://github.com/elidadutra187/claude-skills.git
cd claude-skills
./install.sh --all
```

### Platform-Specific

```bash
# Claude Code only
./install.sh --claude

# VS Code (GitHub Copilot)
./install.sh --vscode

# Cursor
./install.sh --cursor

# Gemini CLI
./install.sh --gemini
```

### Manual Installation

Copy skills to your platform's directory:

| Platform | Skills Directory |
|----------|------------------|
| Claude Code | `~/.claude/skills/` |
| VS Code | `~/.github/skills/` |
| Cursor | `~/.cursor/skills/` |
| Gemini CLI | `~/.gemini/skills/` |

---

## Skills Catalog

### ABP Framework (18 skills)

Complete toolkit for ABP Framework development.

| Skill | Description | Use Case |
|-------|-------------|----------|
| `abp-angular` | Angular UI components, routing, services | Frontend development |
| `abp-blazor` | Blazor Server/WebAssembly components | Blazor UI |
| `abp-ddd` | Domain-Driven Design patterns | Domain layer |
| `abp-ef-core` | Entity Framework Core integration | Data access |
| `abp-microservice` | Microservice architecture | Distributed systems |
| `abp-multi-tenancy` | Multi-tenant features | SaaS applications |
| `abp-authorization` | Permissions and security | Access control |
| `abp-testing` | Integration and unit testing | Quality assurance |
| `abp-mongodb` | MongoDB repositories | NoSQL data |
| `abp-mvc` | MVC and Razor Pages | Web UI |
| `abp-cli` | ABP CLI commands | Tooling |
| `abp-core` | Core module patterns | Foundation |
| `abp-app-nolayers` | Single-layer template | Simple apps |
| `abp-application-layer` | Application services, DTOs | Business logic |
| `abp-dependency-rules` | Project layer dependencies | Architecture |
| `abp-development-flow` | Adding new features | Workflows |
| `abp-infrastructure` | Settings, caching, events | Cross-cutting |
| `abp-module` | Reusable module development | Libraries |

### .NET & Backend (7 skills)

Modern .NET development practices.

| Skill | Description |
|-------|-------------|
| `aspnet-core-api` | RESTful API design with ASP.NET Core |
| `ef-core` | Entity Framework Core patterns |
| `efcore-patterns` | Advanced EF Core optimization |
| `entity-framework-core` | Data access and migrations |
| `security-jwt` | JWT authentication and authorization |
| `modern-csharp-coding-standards` | C# 12+ best practices |
| `design-patterns` | SOLID and GoF patterns |

### Code Quality & Review (8 skills)

Improve code quality and review processes.

| Skill | Description |
|-------|-------------|
| `requesting-code-review` | Structured review requests |
| `receiving-code-review` | Processing review feedback |
| `postgresql-code-review` | PostgreSQL-specific review |
| `sql-code-review` | Universal SQL review |
| `sonarqube-fix` | Fix SonarQube issues |
| `caveman-review` | Token-optimized reviews |
| `caveman-commit` | Compressed commit messages |
| `web-design-reviewer` | UI/UX visual inspection |

### Development Workflows (10 skills)

Structured approaches to software development.

| Skill | Description |
|-------|-------------|
| `brainstorming` | Collaborative design sessions |
| `writing-plans` | Implementation planning |
| `executing-plans` | Plan execution with checkpoints |
| `test-driven-development` | Red-green-refactor cycle |
| `systematic-debugging` | Root-cause analysis |
| `verification-before-completion` | Pre-commit verification |
| `finishing-a-development-branch` | Branch completion workflow |
| `using-git-worktrees` | Git worktree management |
| `subagent-driven-development` | Parallel subagent execution |
| `dispatching-parallel-agents` | Multi-agent coordination |

### Database & SQL (4 skills)

Database optimization and best practices.

| Skill | Description |
|-------|-------------|
| `sql-optimization` | Query performance tuning |
| `postgresql-optimization` | PostgreSQL-specific features |
| `performance-optimization` | General .NET optimization |
| `fluentui-blazor` | FluentUI Blazor components |

### Token Optimization (4 skills)

Reduce token usage for cost efficiency.

| Skill | Description |
|-------|-------------|
| `caveman` | Ultra-compressed communication |
| `caveman-compress` | Compress memory files |
| `caveman-commit` | Short commit messages |
| `rtk-token-killer` | RTK CLI integration |

### Microsoft & Tools (8 skills)

Microsoft ecosystem and tooling.

| Skill | Description |
|-------|-------------|
| `microsoft-docs` | Query Microsoft Learn |
| `microsoft-code-reference` | API references and samples |
| `microsoft-agent-framework` | Build AI agents |
| `microsoft-skill-creator` | Create new skills |
| `building-mcp-servers` | MCP server development |
| `chrome-devtools` | Browser automation |
| `github-issues` | GitHub issue management |
| `json-canvas` | JSON Canvas files |

### Specialized (8 skills)

Domain-specific utilities.

| Skill | Description |
|-------|-------------|
| `migrate-aspnetboilerplate-to-abp` | ABP migration guide |
| `premium-frontend-ui` | High-performance web UX |
| `testing-xunit` | xUnit testing patterns |
| `find-skills` | Skill discovery |
| `create-agent-harness` | Agent infrastructure |
| `harness-repo-structure` | Repository structure |
| `memory-merger` | Memory file management |
| `defuddle` | Clean markdown extraction |
| `writing-skills` | TDD for skill authoring |

---

## Usage

### In Claude Code

```bash
# List available skills
/commands

# Invoke a skill
/brainstorming
/test-driven-development
/caveman
```

### Skill Invocation Pattern

Each skill can be invoked by name. The AI will load the skill's instructions and apply them to your current context.

**Example: Test-Driven Development**
```
User: /test-driven-development
AI: [Loads TDD skill, enforces red-green-refactor cycle]
User: Add a function to validate email addresses
AI: First, let me write a failing test...
```

---

## Tools Included

### RTK (Rust Token Killer)

Reduces token consumption by rewriting shell commands.

```bash
rtk --version
rtk gain  # View savings statistics
```

### Caveman

Ultra-compressed communication mode (~75% token reduction).

```bash
# Enable in session
/caveman

# Use compressed variants
/caveman-commit
/caveman-review
```

---

## Project Structure

```
claude-skills/
├── skills/
│   ├── abp-angular/
│   │   └── SKILL.md
│   ├── abp-blazor/
│   │   └── SKILL.md
│   ├── ... (67 skill directories)
│   └── writing-skills/
│       └── SKILL.md
├── tools/
│   └── install-ai-tools.sh
├── docs/
│   ├── INSTALLATION.md
│   └── CONTRIBUTING.md
├── examples/
│   └── workflow-examples.md
├── install.sh
├── README.md
└── LICENSE
```

---

## Platform Compatibility

| Platform | Skills | Hooks | RTK | Caveman |
|----------|--------|-------|-----|---------|
| Claude Code | ✅ | ✅ | ✅ | ✅ |
| Cursor | ✅ | ✅ | ✅ | ✅ |
| VS Code (Copilot) | ✅ | ✅ | ✅ | ✅ |
| Gemini CLI | ✅ | ✅ | ✅ | ✅ |
| Devin | ✅ | ✅ | ⚠️ | ✅ |

---

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feat/new-skill`)
3. Add your skill in `skills/skill-name/SKILL.md`
4. Update the catalog in README
5. Submit a Pull Request

### Skill Template

```markdown
# Skill Name

## Trigger
When to activate this skill.

## Instructions
Step-by-step guidance for the AI.

## Examples
Usage examples.
```

---

## Uninstall

```bash
# Remove all installations
./rm-backup.sh --uninstall

# Or manually
rm -rf ~/.claude/skills
rm -rf ~/.github/skills
rm -rf ~/.cursor/skills
```

---

## License

MIT License - See [LICENSE](LICENSE) for details.

---

<p align="center">
  <strong>φ</strong><br>
  <em>"Supercharging AI assistants with expert-level domain knowledge"</em>
</p>

<p align="center">
  <sub>Built and maintained by <a href="https://github.com/elidadutra187">Élida Dutra</a></sub>
</p>
