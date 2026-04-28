---
name: mermaid-diagrams
description: "Validate Mermaid diagram syntax and generate high-quality PNG images. Use when users need to create flowcharts, sequence diagrams, or class diagrams for technical documentation."
allowed-tools: Bash, Read, Write
---

# Mermaid Diagrams

Generate and validate Mermaid diagrams with optimized styling for technical documentation.

## Quick Reference

```bash
# Validate syntax
~/.claude/skills/mermaid-diagrams/mermaid.sh validate "flowchart TD
    A --> B"

# Generate PNG from inline code
~/.claude/skills/mermaid-diagrams/mermaid.sh generate "flowchart TD
    A[Start] --> B[End]" output.png

# Generate PNG from file
~/.claude/skills/mermaid-diagrams/mermaid.sh generate-file diagram.mmd output.png
```

## Workflows

### 1. Validation Only
Check syntax without generating output:
```bash
~/.claude/skills/mermaid-diagrams/mermaid.sh validate "MERMAID_CODE"
~/.claude/skills/mermaid-diagrams/mermaid.sh validate-file input.mmd
```

### 2. PNG Generation
Generate high-quality PNG with optimized styling:
```bash
~/.claude/skills/mermaid-diagrams/mermaid.sh generate "MERMAID_CODE" output.png
~/.claude/skills/mermaid-diagrams/mermaid.sh generate-file input.mmd output.png
```

## Supported Diagram Types

### Flowcharts
```mermaid
flowchart TD
    A[Start] --> B{Decision}
    B -->|Yes| C[Action 1]
    B -->|No| D[Action 2]
    C --> E[End]
    D --> E
```

### Sequence Diagrams
```mermaid
sequenceDiagram
    participant Client
    participant Server
    participant DB

    Client->>Server: Request
    Server->>DB: Query
    DB-->>Server: Results
    Server-->>Client: Response
```

### Class Diagrams
```mermaid
classDiagram
    class Service {
        +process(data) Result
        -validate(data) boolean
    }
    class Repository {
        +find(id) Entity
        +save(entity) void
    }
    Service --> Repository
```

## Output Configuration

Default settings optimized for readability:
- **Theme**: neutral (print-friendly)
- **Scale**: 2x (crisp on retina)
- **Background**: white
- **Fonts**: System fonts for clarity
- **Colors**: Soft grays, easy on eyes

## Direct npx Command

For custom options:
```bash
~/Library/pnpm/npx @mermaid-js/mermaid-cli \
    -i input.mmd \
    -o output.png \
    -c ~/.claude/skills/mermaid-diagrams/mermaid-config.json \
    -s 2 \
    -b white
```

## Error Handling

### Parse Error
```
Parse error on line 2:
...A[Start --> B
-----------^
Expecting 'SQE', got 'ARROW'
```
Fix: Check bracket matching and arrow syntax.

### Unknown Diagram Error
```
UnknownDiagramError: No diagram type detected
```
Fix: Ensure code starts with valid type (flowchart, sequenceDiagram, classDiagram).

## Best Practices

### Flowcharts
- Use TD (top-down) or LR (left-right) direction
- Keep node text under 30 characters
- Use subgraphs for logical grouping

### Sequence Diagrams
- Name participants clearly (service names)
- Solid arrows for requests, dashed for responses
- Keep message text brief

### Class Diagrams
- Show key methods only
- Use visibility markers (+public, -private)
- Keep relationships minimal
