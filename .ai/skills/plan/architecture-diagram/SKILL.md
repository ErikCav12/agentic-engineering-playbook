---
name: architecture-diagram
description: Generate clean, professional architecture diagrams as standalone HTML files. Supports system architecture, flowcharts, decision trees, pipeline flows, and agent workflows. Color-coded components, labeled arrows, and legends. Use when the user asks to create architecture diagrams, system diagrams, data flow diagrams, pipeline visualizations, agent workflow diagrams, or any technical diagram showing component relationships.
---

# Architecture Diagram Generator

Create clean, professional architecture diagrams as **standalone HTML files** using inline SVG. The output is a single `.html` file that can be opened in any browser, screenshotted, or embedded in presentations.

---

## Design Language

Follow these visual principles drawn from the reference diagrams:

### Component Types and Colors

Use distinct, soft colors to differentiate component types. Assign colors by role, not by name:

| Role | Fill | Border | Shape |
|---|---|---|---|
| **Input / Data Source** | `#FFB3B3` (soft red/pink) | `#E88A8A` | Rounded rectangle |
| **Agent / Processor** | `#C5CAE9` (soft indigo/blue) | `#9FA8DA` | Rounded rectangle |
| **Output / Result** | `#C8E6C9` (soft green) | `#A5D6A7` | Rounded rectangle |
| **Decision / Router** | `#E0F2F1` (soft teal) | `#80CBC4` | Diamond or rounded rectangle |
| **External Service** | `#B2EBF2` (soft cyan) | `#80DEEA` | Rounded rectangle with double border |
| **Database / Storage** | `#E1BEE7` (soft purple) | `#CE93D8` | Cylinder or rounded rectangle |
| **Container / Group** | `#FFFDE7` (soft yellow) | `#FFF9C4` | Dashed rectangle enclosing children |
| **Orchestrator / Controller** | `#FFF9C4` (soft yellow) | `#FFF176` | Rounded rectangle |

These are defaults. Adapt to the specific diagram. The key rule: **each role gets one color, consistently applied**.

### Typography
- Component names: 13-14px, font-weight 600, dark gray (`#333`)
- Descriptions: 11-12px, font-weight 400, medium gray (`#666`)
- Arrow labels: 11px, font-weight 400, dark gray (`#555`)
- Font family: `system-ui, -apple-system, 'Segoe UI', sans-serif`

### Arrows and Connections
- Stroke: `#888` or `#AAA`, 1.5-2px width
- Use proper SVG `<marker>` arrowheads (small, clean triangles)
- Label arrows with the data/event that flows between components
- Use straight lines with right-angle bends where needed (not bezier curves unless the layout demands it)
- For decision branches: label each path clearly ("Yes" / "No", "Big" / "Small", etc.)

### Layout Principles
- Generous whitespace between components (minimum 60px gaps)
- Align components to an implicit grid
- Flow direction: top-to-bottom for pipelines/flowcharts, left-to-right for system architectures
- Group related components visually (proximity or container boxes)
- Legend/key in top-right or bottom-right corner when 3+ component types exist

### Legend
Include a legend when the diagram has 3 or more distinct component types. Format:
- Small colored squares or circles next to each role name
- Brief one-line description of what that role represents
- Positioned outside the main diagram flow (typically right side or bottom)

---

## Diagram Types

### 1. System Architecture
Components arranged spatially showing how they connect. Good for showing backends, frontends, databases, external services.
- Use container boxes for logical groupings (e.g., "FastAPI Backend", "Frontend")
- Show data flow direction on arrows
- Include external services as distinct shapes

### 2. Pipeline / Flow
Linear or branching flow from input to output. Good for AI/ML pipelines, data processing.
- Top-to-bottom layout
- Decision points as diamonds or teal rounded rectangles
- Branch paths labeled clearly
- Outputs in green at terminal nodes

### 3. Agent Workflow
Shows how agents, tools, and data interact. Good for LLM systems, multi-agent architectures.
- Agents in indigo/blue
- Tools/capabilities branching off agents
- Data stores connected with bidirectional arrows where appropriate
- Confidence routing shown as branching paths

### 4. Decision Tree
Sequential decision points with branching outcomes.
- Decision nodes in teal
- Branch labels on arrows
- Terminal nodes colored by outcome type
- Left-to-right or top-to-bottom flow

---

## Implementation

Generate a single standalone HTML file:

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>[Diagram Title]</title>
    <style>
        /* Reset and base styles */
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body {
            background: #FAFAFA;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 40px;
        }
        .diagram-container {
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            padding: 40px;
            max-width: 1200px;
        }
    </style>
</head>
<body>
    <div class="diagram-container">
        <svg><!-- All diagram content here --></svg>
    </div>
</body>
</html>
```

### SVG Construction Rules

1. **Calculate layout first.** Before writing SVG, determine:
   - How many components and their roles
   - The flow direction and branching structure
   - Which components connect to which
   - Where the legend goes

2. **Use `<defs>` for reusable elements:**
   - Arrowhead markers
   - Drop shadow filters (subtle: `stdDeviation="2"`, opacity 0.1)
   - Common gradients if needed

3. **Build components as `<g>` groups:**
   ```svg
   <g transform="translate(x, y)">
       <rect rx="8" width="160" height="70" fill="#C5CAE9" stroke="#9FA8DA" stroke-width="1.5"/>
       <text x="80" y="30" text-anchor="middle" font-weight="600" font-size="13" fill="#333">Component Name</text>
       <text x="80" y="48" text-anchor="middle" font-size="11" fill="#666">Brief description</text>
   </g>
   ```

4. **Draw arrows after components:**
   ```svg
   <line x1="start" y1="start" x2="end" y2="end" stroke="#888" stroke-width="1.5" marker-end="url(#arrowhead)"/>
   <text x="midpoint" y="midpoint-8" text-anchor="middle" font-size="11" fill="#555">Label</text>
   ```

5. **For right-angle paths, use `<path>`:**
   ```svg
   <path d="M startX startY L midX startY L midX endY L endX endY" fill="none" stroke="#888" stroke-width="1.5" marker-end="url(#arrowhead)"/>
   ```

---

## Process

1. **Understand the system.** Read the user's description or codebase. Identify all components, their roles, and how they connect.
2. **Classify components.** Assign each a role (input, agent, output, decision, external, storage, container, orchestrator).
3. **Determine layout.** Choose diagram type and flow direction. Sketch the spatial arrangement mentally.
4. **Calculate coordinates.** Place components on a grid with generous spacing. Account for arrow routing.
5. **Generate HTML.** Single file, inline SVG, all styles embedded. No external dependencies.
6. **Verify.** Open in browser. Check: all components visible, arrows connect correctly, labels readable, legend present if needed.

---

## Rules

- **No external dependencies.** Everything inline in one HTML file.
- **No JavaScript required.** Pure HTML + CSS + SVG. Interactive hover effects via CSS are acceptable but optional.
- **Consistent colors.** Same role = same color throughout the diagram.
- **Readable at a glance.** If you squint and can't tell what the diagram shows, simplify.
- **Arrows must connect to the correct components.** Double-check start and end coordinates.
- **Size the SVG viewBox appropriately.** Don't hardcode dimensions that clip content.
- **White or very light gray background.** The diagram container should have a subtle shadow on white.
