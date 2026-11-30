# Contributing Guide

Thank you for your interest in contributing to the Claude Skills Collection!

## Licensing and provenance gate

Do not import a third-party skill until its exact source version, applicable license, copyright notice and redistribution permission have been verified. Record the evidence and local modifications in [PROVENANCE.md](../PROVENANCE.md). Missing or conflicting notices block inclusion in a new release. Submit links to upstream sources instead of copied material where rights are unresolved.

## How to Contribute

### Adding a New Skill

1. **Fork the Repository**

```bash
git clone https://github.com/YOUR_USERNAME/claude-skills.git
cd claude-skills
```

2. **Create a Feature Branch**

```bash
git checkout -b feat/my-new-skill
```

3. **Create the Skill Directory**

```bash
mkdir -p skills/my-new-skill
```

4. **Write the Skill File**

Create `skills/my-new-skill/SKILL.md` following the template below.

5. **Update the README**

Add your skill to the appropriate category in the main README.

6. **Submit a Pull Request**

```bash
git add .
git commit -m "feat: add my-new-skill for X"
git push origin feat/my-new-skill
```

Then open a Pull Request on GitHub.

## Skill Template

```markdown
# Skill Name

Brief description of what this skill does.

## Trigger

When should this skill be activated? Examples:
- "Use when implementing authentication"
- "Use when reviewing SQL queries"

## Instructions

Step-by-step guidance for the AI:

1. First, do this...
2. Then, check for...
3. Finally, ensure...

## Guidelines

- Guideline 1
- Guideline 2
- Guideline 3

## Examples

### Example 1: Basic Usage

```
User: [example prompt]
AI: [expected behavior]
```

### Example 2: Advanced Usage

```
User: [example prompt]
AI: [expected behavior]
```

## Anti-Patterns

Things the AI should avoid:

- Don't do X
- Avoid Y
- Never Z

## References

- [Link to documentation](https://example.com)
- [Related skill](../related-skill/)
```

## Skill Guidelines

### Naming Convention

- Use lowercase with hyphens: `my-skill-name`
- Be descriptive but concise
- Prefix domain-specific skills: `abp-`, `sql-`, `efcore-`

### Content Guidelines

1. **Be Specific**: Provide clear, actionable instructions
2. **Include Examples**: Show expected input/output
3. **Avoid Ambiguity**: Use precise language
4. **Keep Updated**: Ensure compatibility with latest versions

### Quality Checklist

Before submitting:

- [ ] Skill has a clear purpose
- [ ] Instructions are actionable
- [ ] Examples are included
- [ ] No typos or errors
- [ ] README is updated
- [ ] Tested with at least one platform

## Code of Conduct

- Be respectful and constructive
- Focus on improving the project
- Help others learn and grow

## Questions?

Open an issue if you have questions or need help with your contribution.
