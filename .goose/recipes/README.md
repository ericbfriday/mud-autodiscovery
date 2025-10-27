# Goose Recipes - Automated Development Cycle

Scheduled automation recipes for MUD learning application development using SuperClaude framework.

## 📋 Recipe Overview

| Recipe | Schedule | Duration | Purpose |
|--------|----------|----------|---------|
| 01-daily-discovery | Daily 9:00 AM | 15-20 min | Discover and catalog new MUDs |
| 02-nightly-testing | Daily 2:00 AM | 30-45 min | Throttled connection testing |
| 03-weekly-development | Monday 10:00 AM | 60-90 min | Weekly development sprint |
| 04-continuous-improvement | Hourly | 5-10 min | Incremental optimizations |
| 05-monthly-architecture | 1st of month 9:00 AM | 90-120 min | Deep architecture review |
| 06-protocol-documentation | Wednesday 6:00 AM | 30-45 min | Protocol docs update |
| 07-integration-testing | Every 6 hours | 20-30 min | E2E and accessibility tests |

## 🚀 Quick Start

### Manual Execution

```bash
# Run a specific recipe
goose recipe run 01-daily-discovery

# Run all recipes
goose recipe run --all

# Dry run (preview without executing)
goose recipe run 03-weekly-development --dry-run
```

### Scheduled Execution

#### Option 1: Using cron (Linux/Mac)

```bash
# Edit crontab
crontab -e

# Add recipe schedules
0 9 * * * cd /path/to/Realms-of-Dragonlcrlbs && goose recipe run 01-daily-discovery
0 2 * * * cd /path/to/Realms-of-Dragonlcrlbs && goose recipe run 02-nightly-testing
0 10 * * 1 cd /path/to/Realms-of-Dragonlcrlbs && goose recipe run 03-weekly-development
0 * * * * cd /path/to/Realms-of-Dragonlcrlbs && goose recipe run 04-continuous-improvement
0 9 1 * * cd /path/to/Realms-of-Dragonlcrlbs && goose recipe run 05-monthly-architecture
0 6 * * 3 cd /path/to/Realms-of-Dragonlcrlbs && goose recipe run 06-protocol-documentation
0 */6 * * * cd /path/to/Realms-of-Dragonlcrlbs && goose recipe run 07-integration-testing
```

#### Option 2: Using GitHub Actions

See `.github/workflows/goose-recipes.yml` for automated cloud execution.

#### Option 3: Using systemd timers (Linux)

```bash
# Create timer units in /etc/systemd/system/
sudo systemctl enable --now goose-daily-discovery.timer
```

## 📊 Recipe Details

### 01 - Daily MUD Discovery
**Purpose**: Systematically discover and catalog new MUDs
**Key Features**:
- Deep research using Tavily MCP
- Parallel verification (max 3 concurrent)
- Updates MUD catalog JSON
- Generates daily discovery reports

**Outputs**:
- `claudedocs/research/discovery-YYYY-MM-DD.md`
- `claudedocs/research/mud-catalog.json`

### 02 - Nightly Connection Testing
**Purpose**: Test MUD connectivity with strict throttling
**Key Features**:
- 30-second throttle between connections
- Max 3 concurrent connections
- Protocol detection (Telnet, GMCP, MSDP)
- Failure pattern analysis

**Safety**:
- ✅ Rate limiting enforced
- ✅ Credential sanitization
- ✅ Respectful testing hours (2 AM)

**Outputs**:
- `test-logs/nightly-YYYY-MM-DD.log`
- `claudedocs/architecture/test-analysis-YYYY-MM-DD.md`

### 03 - Weekly Development Sprint
**Purpose**: Complete development cycle (plan → develop → test → document)
**Key Features**:
- Sprint planning with brainstorming
- Architecture design phase
- Implementation with 3 iterations
- Comprehensive testing
- Automated documentation
- Code review and retrospective

**Outputs**:
- `claudedocs/plans/sprint-YYYY-Wxx.md`
- `claudedocs/architecture/design-YYYY-Wxx.md`
- `test-logs/weekly-YYYY-Wxx.log`
- `claudedocs/reflections/review-YYYY-Wxx.md`
- `claudedocs/reflections/retrospective-YYYY-Wxx.md`

### 04 - Continuous Improvement
**Purpose**: Hourly incremental optimizations
**Key Features**:
- Quick analysis of recent changes
- Auto-apply safe improvements
- Linting and formatting
- Type checking

**Safety**: Only applies non-breaking changes

### 05 - Monthly Architecture Review
**Purpose**: Deep architectural analysis and planning
**Key Features**:
- Ultra-deep analysis (--ultrathink)
- Technical debt assessment
- Dependency audit
- Performance benchmarking
- Security scanning
- Business panel review
- Next month's roadmap generation

**Outputs**:
- Comprehensive architecture review
- Technical debt report
- Security audit
- Business strategy analysis
- Refactoring plan
- Next month's roadmap

### 06 - Protocol Documentation
**Purpose**: Keep protocol documentation current
**Key Features**:
- Analyze test logs for protocol patterns
- Update protocol module docs
- Generate comprehensive reference
- Create usage examples

**Outputs**:
- `claudedocs/reference/protocol-guide-YYYY-MM-DD.md`
- `packages/mud-protocols/README.md`
- Protocol usage examples

### 07 - Integration Testing
**Purpose**: E2E and accessibility testing
**Key Features**:
- Playwright browser automation
- Multi-browser testing (Chromium, Firefox)
- Visual regression testing
- Automated accessibility compliance (WCAG)
- Auto-fix safe issues

**Quality Gates**:
- E2E pass rate >= 90%
- No critical a11y violations

## 🔧 Configuration

### Environment Variables Required

```bash
# .env.local
TAVILY_API_KEY=your_tavily_key
GOOSE_SESSION_DIR=.goose/sessions
GOOSE_LOG_LEVEL=info
```

### SuperClaude Flags

Recipes automatically use appropriate flags:

- `--research`: Deep research mode
- `--delegate`: Parallel sub-agent processing
- `--token-efficient` / `--uc`: Compressed communication
- `--think` / `--think-hard` / `--ultrathink`: Analysis depth
- `--safe-mode`: Maximum validation
- `--validate`: Pre-execution checks
- `--loop`: Iterative improvement
- `--brainstorm`: Requirements discovery
- `--introspect`: Meta-cognitive analysis

### MCP Server Usage

| Recipe | MCP Servers |
|--------|-------------|
| Daily Discovery | Tavily, Sequential, Serena |
| Nightly Testing | Sequential, Serena |
| Weekly Development | All servers |
| Continuous Improvement | Morphllm, Serena |
| Monthly Architecture | All servers |
| Protocol Documentation | Context7, Serena |
| Integration Testing | Playwright, Sequential |

## 📈 Monitoring

### View Recipe Logs

```bash
# View latest recipe execution
goose recipe logs 01-daily-discovery

# View all recipe logs
goose recipe logs --all

# Follow logs in real-time
goose recipe logs 03-weekly-development --follow
```

### Recipe Status

```bash
# Check recipe status
goose recipe status

# View recipe history
goose recipe history 01-daily-discovery
```

## 🔔 Notifications

Recipes support multiple notification channels:

```yaml
notifications:
  success: "✅ Recipe completed"
  failure: "❌ Recipe failed"
  warning: "⚠️ Recipe completed with warnings"

  # Optional: Configure external notifications
  slack:
    webhook_url: $SLACK_WEBHOOK
  email:
    to: dev@example.com
  discord:
    webhook_url: $DISCORD_WEBHOOK
```

## 🛡️ Safety Features

### Throttling Enforcement
- **Connection Testing**: 30-second delays enforced
- **Max Concurrent**: 3 connections maximum
- **Rate Limiting**: Built into all network operations

### Quality Gates
- **Security**: No critical vulnerabilities allowed
- **Testing**: Minimum 70% coverage required
- **Accessibility**: WCAG compliance enforced
- **Performance**: No >10% regressions

### Safe Mode
- Pre-execution validation
- Conservative execution
- Auto-rollback on failures
- Credential sanitization

## 🔄 Development Lifecycle

```
Hourly:     Continuous Improvement (lint, format, types)
            ↓
Every 6h:   Integration Testing (E2E, a11y)
            ↓
Daily:      MUD Discovery (9 AM) → Connection Testing (2 AM)
            ↓
Weekly:     Development Sprint (Monday 10 AM)
            ↓
Monthly:    Architecture Review (1st of month)
```

## 📝 Customization

### Create Custom Recipe

```yaml
---
name: my-custom-recipe
description: Custom automation workflow
version: 1.0.0
schedule: "0 12 * * *"  # Daily at noon

steps:
  - name: Step Name
    action: action_type
    flags:
      - --flag1
      - --flag2
    script: |
      # Your commands here
      /sc:command --options

outputs:
  - path/to/output.md

notifications:
  success: "✅ Custom recipe completed"
```

### Override Recipe Settings

```bash
# Run with custom flags
goose recipe run 01-daily-discovery --flags="--ultrathink --all-mcp"

# Run with different output
goose recipe run 06-protocol-documentation --output custom/path/

# Run with modified schedule (one-time)
goose recipe run 03-weekly-development --now
```

## 🧪 Testing Recipes

```bash
# Dry run (preview without executing)
goose recipe run 01-daily-discovery --dry-run

# Validate recipe syntax
goose recipe validate 03-weekly-development

# Test recipe without side effects
goose recipe test 02-nightly-testing
```

## 📚 Best Practices

1. **Review Outputs**: Check `claudedocs/` regularly for insights
2. **Monitor Failures**: Address recipe failures promptly
3. **Adjust Schedules**: Tune schedules based on resource usage
4. **Session Management**: Use `/sc:load` and `/sc:save` for context
5. **Quality Gates**: Don't bypass quality checks
6. **Safe Testing**: Respect throttling in connection tests
7. **Documentation**: Keep protocol docs updated
8. **Retrospectives**: Review weekly sprint outcomes

## 🐛 Troubleshooting

### Recipe Not Running

```bash
# Check recipe schedule
goose recipe schedule

# Verify recipe syntax
goose recipe validate <recipe-name>

# Check logs for errors
goose recipe logs <recipe-name> --tail 100
```

### Connection Test Failures

- Verify throttle settings (30-second delays)
- Check MUD catalog for invalid entries
- Review test logs for patterns
- Ensure max concurrent connections <= 3

### Memory Issues

```bash
# Clear old sessions
/sc:save --cleanup

# Reduce parallelization
goose recipe run --concurrency 2
```

## 📖 Additional Resources

- [SuperClaude Framework](/.claude/)
- [Goose Configuration](/.goose-superclaude.yaml)
- [MCP Server Documentation](/.claude/MCP_*.md)
- [Development Modes](/.claude/MODE_*.md)

## 🤝 Contributing

To add new recipes:

1. Create YAML file in `.goose/recipes/`
2. Follow naming convention: `##-recipe-name.yaml`
3. Test with `--dry-run`
4. Update this README
5. Submit PR with recipe description

## 📄 License

Part of Realms of Dragon LCRLBS project.
