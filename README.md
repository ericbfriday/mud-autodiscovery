# MUD Auto-Discovery & Research Framework

This folder contains the complete MUD (Multi-User Dungeon) research and automation framework that was extracted from the main Goose workspace configuration.

## Overview

The MUD Auto-Discovery framework provides:

- **Systematic MUD Discovery**: Research and catalog active MUDs using Tavily-powered web research
- **Throttled Connection Testing**: Respectful, rate-limited testing of MUD servers (1 connection per 30 seconds)
- **Protocol Analysis**: Support for Telnet, GMCP, and MSDP protocol analysis
- **Educational Applications**: Tools for learning MUD development and protocols
- **Memory-Backed Workflows**: Persistent session context using Serena MCP

## Quick Start

### Using the MUD Configuration

```bash
# Navigate to the mud-autodiscovery folder
cd mud-autodiscovery

# Start MUD discovery research
goose session -n discovery

# Build MUD learning applications
goose session -n development

# Test MUD connections (throttled)
goose session -n testing

# Update documentation
goose session -n documentation

# Deep analysis and reflection
goose session -n analysis
```

### Available Profiles

1. **discovery** - Research and catalog active MUDs using Tavily
2. **testing** - Throttled connection testing with safety measures
3. **development** - Build MUD learning applications
4. **documentation** - Evolve documentation as code changes
5. **analysis** - Deep analysis and reflection on implementations

## Key Features

### MUD Discovery Workflow
- Tavily-powered research for active MUD servers
- Systematic cataloging with metadata
- Protocol documentation research
- Educational MUD identification

### Connection Testing Framework
- Throttled testing (1 connection per 30 seconds)
- Respectful rate limiting and timeout handling
- Protocol detection (Telnet, GMCP, MSDP)
- Credential sanitization and privacy protection

### Application Architecture
Planned applications include:
- `mud-discovery-tool` - Research and catalog active MUDs
- `mud-connection-tester` - Throttled connection testing utility
- `mud-protocol-analyzer` - Analyze and document MUD protocols
- `mud-client-tutorial` - Interactive tutorial for building MUD clients
- `mud-command-reference` - Searchable command reference

### MCP Server Integration
- **Sequential**: Complex reasoning and analysis
- **Serena**: Memory persistence and symbol operations
- **Tavily**: Web research and MUD discovery
- **Context7**: Official documentation lookup
- **Magic**: UI component generation
- **Playwright**: E2E testing

## Safety and Ethics

This framework includes built-in safety measures:
- Throttled connections with respect for server resources
- Rate limiting and timeout handling
- Credential sanitization in logs
- Respectful testing practices
- Honor robots.txt equivalent policies

## Development Workflow

Follows the SuperClaude framework with five phases:
1. **PLAN** - Requirements analysis and design
2. **DEVELOP** - Implementation and construction  
3. **TEST** - Testing and quality assurance
4. **DOCUMENT** - Documentation and knowledge capture
5. **REFLECT** - Analysis and optimization

## Requirements

### Environment
- Node.js >= 18.0.0
- pnpm package manager

### API Keys
- `TAVILY_API_KEY` (required for MUD discovery)
- `GEMINI_API_KEY` (optional)
- `OPENAI_API_KEY` (optional)

### Dependencies
- Core: Next.js, React, TypeScript, Tailwind CSS
- MUD-specific: telnet-client, ws, socket.io-client
- Testing: Vitest, Playwright
- Tooling: ESLint, Prettier, tsx

## Getting Started

1. **Setup Environment**:
   ```bash
   # Install dependencies
   pnpm install
   
   # Configure API keys
   echo "TAVILY_API_KEY=your_key_here" >> .env.local
   ```

2. **Start Discovery Session**:
   ```bash
   goose session -n discovery
   ```

3. **Follow the Workflow**:
   - Research active MUDs
   - Catalog findings
   - Build testing infrastructure
   - Develop learning applications
   - Document everything

## Documentation Structure

The framework generates documentation in:
- `claudedocs/research/` - Research findings and reports
- `claudedocs/architecture/` - System architecture documentation
- `claudedocs/tutorials/` - Interactive tutorials
- `claudedocs/reflections/` - Phase completion reflections
- `test-logs/` - Connection testing logs

## Note

This folder was extracted from the main workspace to keep MUD research and automation capabilities separate while preserving all functionality. You can move this folder out of the main repository while maintaining the complete MUD discovery framework.