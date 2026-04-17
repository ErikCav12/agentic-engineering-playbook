# Analysis framework

## Extracting from discovery material

Discovery material (transcripts, call summaries, sales notes) is directional input. It may be AI-summarised, paraphrased, or incomplete. Treat it as a starting point, not ground truth.

### Step 1: Map core functions

Identify 3-5 distinct processes the client performs. For each:

| Extract | Example |
|---------|---------|
| What goes in | Raw bid data, PDFs, website content |
| What comes out | Structured alerts, classified records, scraped data |
| Who does it | Team of 10, specialist classifiers, outsourced vendor |
| What breaks | Scripts fail silently, manual bottleneck on PDFs |
| Volume | 700K/year, 2K/day, 200 new scripts/month |

### Step 2: Capture scale metrics

Pull every number. Present as a chip layout or table:
- Annual/daily volume
- Team size
- Data size (historical records, documents)
- SLAs (turnaround time, accuracy targets)
- Coverage (what % of the addressable space they serve)

### Step 3: Apply the reframe

The stated pain is what the client says in the call. The actual constraint is what's really holding them back.

Pattern: "The stated pain is [X], but the real constraint is [Y]. Every hour spent on [X] is an hour not spent on [Z], which is where the growth comes from."

Example: "The stated pain is scraping (scripts break constantly). The real constraint is capacity — the team can't grow because they're stuck maintaining what they have."

The reframe is the most important insight in the document. It demonstrates that you've thought beyond what you were told.

### Step 4: Build the assumptions table

For every claim you're making that isn't directly supported by discovery data, make it an explicit assumption with a confidence level:

| Confidence | Meaning | Example |
|-----------|---------|---------|
| High | Directly stated or strongly implied in discovery | "700K opportunities/year" |
| Medium | Reasonable inference from available data | "Historical records include correct labels" |
| Low | Educated guess, needs validation | "PDFs are machine-readable" |

For each assumption, state what changes if it's wrong. This shows the Principal where the plan is fragile.

### Step 5: Generate open questions

Group by category. Each question must have a "why it matters" column that links to a specific decision or approach in the document.

Categories: data readiness, workflow detail, accuracy bar, security/privacy, business priority, infrastructure.

### Step 6: Build the ROI framework

Structure value levers as a table:

| Column | Content |
|--------|---------|
| Value lever | Name (team capacity, coverage growth, speed, quality) |
| Why it creates value | One sentence on the causal mechanism |
| What we can say now | Evidence from discovery |
| What we need from the client | Specific data to quantify |

Close with a note on strategy: "Rather than presenting projections, propose building the ROI model together. Ask what they'd need to quantify to build an internal business case."

## Competitive research (when applicable)

Search for:
- Funded competitors in the client's space (Crunchbase, news)
- What capabilities competitors are building (product pages, press releases)
- Market layer analysis: where the client sits (data vs intelligence, infrastructure vs application)
- Whether the client's position is a moat or a commodity

Present competitive context in internal flags only. Do not raise competitor names with the client unless they do first.
