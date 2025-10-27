# Goose Recipes - Quick Start Guide

Get up and running with automated MUD development cycles in minutes.

## ⚡ Prerequisites

```bash
# 1. Install Goose (if not already installed)
# Follow installation instructions at https://goose.example.com

# 2. Verify installation
goose --version

# 3. Install project dependencies
pnpm install

# 4. Configure environment
cp .env.local.example .env.local
# Add your TAVILY_API_KEY to .env.local
```

## 🚀 Quick Commands

### List Available Recipes

```bash
./.goose/run-recipes.sh list
```

### Run a Single Recipe (Manual)

```bash
# Daily MUD Discovery
./.goose/run-recipes.sh run 01-daily-discovery

# Weekly Development Sprint
./.goose/run-recipes.sh run 03-weekly-development

# Preview without executing (dry run)
./.goose/run-recipes.sh dry-run 01-daily-discovery
```

### Run All Recipes

```bash
./.goose/run-recipes.sh run-all
```

### View Recipe Logs

```bash
# View latest log
./.goose/run-recipes.sh logs 01-daily-discovery

# Follow logs in real-time
./.goose/run-recipes.sh logs 02-nightly-testing --follow
```

### Check Status

```bash
./.goose/run-recipes.sh status
```

## 📅 Automated Scheduling

### Option 1: Local Cron (Recommended for Development)

```bash
# Install cron schedules
./.goose/run-recipes.sh schedule

# Verify schedules
crontab -l

# Remove schedules
./.goose/run-recipes.sh unschedule
```

### Option 2: GitHub Actions (Recommended for Production)

Recipes automatically run via GitHub Actions when you push to main:

- `.github/workflows/goose-recipes.yml`

Schedules:
- **Daily 9 AM**: MUD Discovery
- **Daily 2 AM**: Connection Testing
- **Monday 10 AM**: Development Sprint
- **Every Hour**: Continuous Improvement
- **1st of Month 9 AM**: Architecture Review
- **Wednesday 6 AM**: Protocol Documentation
- **Every 6 Hours**: Integration Testing

### Option 3: systemd Timers (Linux Production)

```bash
# Create timer units
sudo cp .goose/systemd/*.timer /etc/systemd/system/
sudo cp .goose/systemd/*.service /etc/systemd/system/

# Enable and start
sudo systemctl enable --now goose-daily-discovery.timer
sudo systemctl enable --now goose-weekly-development.timer

# Check status
systemctl list-timers | grep goose
```

## 📊 Recipe Overview

| Recipe | Frequency | Purpose | Duration |
|--------|-----------|---------|----------|
| 01-daily-discovery | Daily 9 AM | Discover new MUDs | 15-20 min |
| 02-nightly-testing | Daily 2 AM | Test MUD connections | 30-45 min |
| 03-weekly-development | Mon 10 AM | Full dev sprint | 60-90 min |
| 04-continuous-improvement | Hourly | Incremental fixes | 5-10 min |
| 05-monthly-architecture | 1st of month | Deep analysis | 90-120 min |
| 06-protocol-documentation | Wed 6 AM | Update protocol docs | 30-45 min |
| 07-integration-testing | Every 6h | E2E & accessibility | 20-30 min |

## 🎯 Typical Workflow

### Day 1: Initial Setup

```bash
# 1. Configure environment
echo "TAVILY_API_KEY=your_key_here" >> .env.local

# 2. Run discovery to populate MUD catalog
./.goose/run-recipes.sh run 01-daily-discovery

# 3. Run initial tests
./.goose/run-recipes.sh run 02-nightly-testing

# 4. Review results
cat claudedocs/research/mud-catalog.json
```

### Week 1: Development Cycle

```bash
# Monday: Plan weekly sprint
./.goose/run-recipes.sh run 03-weekly-development

# Wednesday: Update protocol docs
./.goose/run-recipes.sh run 06-protocol-documentation

# Daily: Check continuous improvements
./.goose/run-recipes.sh status
```

### Month 1: Architecture Review

```bash
# 1st of month: Deep analysis
./.goose/run-recipes.sh run 05-monthly-architecture

# Review outputs
cat claudedocs/architecture/monthly-review-*.md
cat claudedocs/plans/roadmap-*.md
```

## 📁 Output Structure

```
claudedocs/
├── plans/                  # Sprint plans, roadmaps
│   ├── sprint-2025-W15.md
│   └── roadmap-2025-05.md
├── research/               # MUD discovery results
│   ├── discovery-2025-04-10.md
│   └── mud-catalog.json
├── architecture/           # Design docs, reviews
│   ├── monthly-review-2025-04.md
│   └── tech-debt-2025-04.md
└── reflections/            # Retrospectives, reviews
    ├── retrospective-2025-W15.md
    └── review-2025-W15.md

test-logs/
├── nightly-2025-04-10.log
├── e2e-2025-04-10-0600.log
└── weekly-2025-W15.log

.goose/
├── logs/                   # Recipe execution logs
├── sessions/               # Session state
└── recipes/                # Recipe definitions
```

## 🔍 Monitoring & Debugging

### Check Recent Executions

```bash
# View status
./.goose/run-recipes.sh status

# View history
./.goose/run-recipes.sh history

# View specific recipe history
./.goose/run-recipes.sh history 01-daily-discovery
```

### Debug Failed Recipe

```bash
# 1. View logs
./.goose/run-recipes.sh logs <recipe-name>

# 2. Validate recipe
./.goose/run-recipes.sh validate <recipe-name>

# 3. Dry run to preview
./.goose/run-recipes.sh dry-run <recipe-name>

# 4. Fix and re-run
./.goose/run-recipes.sh run <recipe-name>
```

### Cleanup Old Logs

```bash
# Clean logs older than 30 days (default)
./.goose/run-recipes.sh cleanup

# Clean logs older than 60 days
./.goose/run-recipes.sh cleanup 60
```

## 🛡️ Safety Features

### Throttling (Connection Testing)

- **30-second delays** between connections enforced
- **Max 3 concurrent** connections
- **Respectful testing hours** (2 AM for nightly tests)

### Quality Gates

- **Test Coverage**: Minimum 70% required
- **Security**: No critical vulnerabilities
- **Accessibility**: WCAG compliance enforced
- **Performance**: No >10% regressions

### Safe Mode

All recipes include:
- Pre-execution validation
- Auto-rollback on failures
- Credential sanitization
- Non-breaking changes only

## 📝 Customization

### Override Recipe Flags

```bash
# Run with custom flags
GOOSE_FLAGS="--ultrathink --all-mcp" ./.goose/run-recipes.sh run 05-monthly-architecture

# Run with different concurrency
GOOSE_CONCURRENCY=2 ./.goose/run-recipes.sh run 03-weekly-development
```

### Create Custom Recipe

1. Create YAML file in `.goose/recipes/`
2. Follow naming: `##-recipe-name.yaml`
3. Test with dry-run
4. Add to scheduler

Example:

```yaml
---
name: my-custom-recipe
description: Custom workflow
version: 1.0.0
schedule: "0 12 * * *"

steps:
  - name: Custom Step
    script: |
      /sc:command --options
```

## 🚨 Troubleshooting

### Recipe Not Running

```bash
# Check logs
./.goose/run-recipes.sh logs <recipe-name>

# Validate syntax
./.goose/run-recipes.sh validate <recipe-name>

# Check environment
cat .env.local | grep TAVILY_API_KEY
```

### Connection Test Failures

```bash
# Check throttle settings
grep -A5 "throttle" .goose/recipes/02-nightly-testing.yaml

# Review test logs
cat test-logs/nightly-*.log | grep -i error

# Verify MUD catalog
cat claudedocs/research/mud-catalog.json | jq .
```

### Memory/Performance Issues

```bash
# Reduce concurrency
GOOSE_CONCURRENCY=2 ./.goose/run-recipes.sh run <recipe-name>

# Clean old sessions
./.goose/run-recipes.sh cleanup 7

# Use token efficiency mode
GOOSE_FLAGS="--uc" ./.goose/run-recipes.sh run <recipe-name>
```

## 📚 Next Steps

1. **Review Documentation**: Read `.goose/recipes/README.md`
2. **Explore Recipes**: Check individual YAML files for details
3. **Set Up Scheduling**: Choose cron, GitHub Actions, or systemd
4. **Monitor Results**: Review `claudedocs/` outputs regularly
5. **Customize Workflows**: Adjust recipes for your needs

## 🤝 Getting Help

- **Recipe Issues**: Check `.goose/logs/` for errors
- **Configuration**: Review `.goose-superclaude.yaml`
- **SuperClaude Modes**: See `/.claude/MODE_*.md`
- **MCP Servers**: Check `/.claude/MCP_*.md`

## 🎓 Learning Resources

- [SuperClaude Framework](/.claude/)
- [MCP Documentation](/.claude/MCP_*.md)
- [Development Modes](/.claude/MODE_*.md)
- [Goose Configuration](/.goose-superclaude.yaml)

---

**Ready to automate?** Run your first recipe:

```bash
./.goose/run-recipes.sh run 01-daily-discovery
```

🚀 **Happy automating!**
