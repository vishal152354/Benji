# Performance Measures

This is where TOC most directly attacks mainstream management. Every accounting methodology developed in the last 40 years — ABC, BSC, Lean Accounting — has been an attempt to fix a broken measurement system. TOC's diagnosis: all of them treat symptoms. The root cause is the cost-world assumption that you can optimize systems by optimizing parts.

### Why Traditional Accounting Is Broken

Cost accounting was designed for a world where direct labor dominated cost (pre-1950s). Today, labor is 10-15% of manufacturing cost; overhead is 60-70%. When you allocate that overhead using direct labor-hours, you get product cost numbers that are fiction.

The accounting profession knows this. Four alternatives have been proposed:

| Method | Core Idea | Fatal Flaw |
|--------|-----------|------------|
| **Direct/Variable Costing** | Separate fixed and variable costs | Fixed costs are still allocated arbitrarily per period |
| **Activity-Based Costing (ABC)** | Allocate costs to "activities" with drivers | Data collection nightmare; all costs assumed variable over time; focuses on cost reduction not T generation |
| **Balanced Scorecard** | Four perspectives: financial, customers, processes, learning | 70% of orgs adopt; 90% of adopters fail to execute strategy; too many measures, no deconfliction |
| **Lean Accounting** | Value streams instead of departments | Requires dedicated resources per stream (duplication of costs); still allocates common fixed costs |

**Why all four fail the same way:** None identifies the constraint. Without knowing the constraint, there is no way to correctly evaluate any decision about product mix, investment, outsourcing, or quality improvement.

> **Goldratt's critique:** "Accounting has not adapted to the systems view. It still reports local performance as if local optima aggregate to global optima. They don't."

**The Inventory-GAAP Paradox** — the most dangerous trap: When you reduce WIP and finished goods inventory (as TOC correctly demands), GAAP income *drops* temporarily. Why? Inventory carries fixed manufacturing overhead as an asset. Lower inventory = lower assets = fixed costs move to expense = lower reported income. A company doing the right thing gets punished by its own financial statements.

The Throughput income statement has the same net income *over the long run* as GAAP, but tracks reality much more accurately period-by-period. You can reconcile TA to GAAP with simple journal entries — keep internal reporting in TA, convert at period-end for external reporting.

### The Three TOC Metrics

Everything in TOC finance collapses to three numbers:

```
T  = Throughput     = Revenue − Totally Variable Costs (TVC)
                     TVC = only costs with a 1:1 relationship to the unit
                     (materials, sales commissions, shipping)
                     NOT labor, NOT overhead

I  = Inventory/     = All money the system has invested to turn into T
     Investment       (raw materials, WIP, finished goods, PPE, patents)
                     Valued at TVC only — no added value from labor/overhead

OE = Operating      = All money the system spends to turn I into T
     Expenses         (wages, rent, utilities, depreciation — all "fixed" costs)
```

**Why this is different from contribution margin accounting:**
- TA's T ≈ contribution margin (same basic structure)
- But TA never allocates OE to products
- A product's "cost" in TA is only its TVC
- This means: a product with any positive T makes a positive contribution, even if its "fully absorbed cost" > its selling price

**The ROI Hierarchy:**
```
ROI = (T − OE) / I
    = Profit / Investment

Where:
  Profit      = T − OE
  Investment  = Inventory + PP&E
  Throughput  = Revenue − TVC
```

**The correct decision rule for any change:** Does ΔT − ΔOE > 0, and is ΔI acceptable?

### Product Mix Optimization

**The single most important practical application of TA.** When capacity is constrained, you cannot fill all demand. The question is: which product mix maximizes T?

Traditional answer: rank by gross margin per unit → **wrong**.
ABC answer: rank by activity-based gross profit per unit → **also wrong**.
TOC answer: rank by **Throughput per Constraint Unit of Time** (T/CU).

**Worked Example (Chapter 13, Goldratt's P-Q variant):**

Three products, Resource 2 is the constraint (2400 min/week available):

| Product | Units Demand/wk | Selling Price | TVC | T/unit | Res.2 min/unit | T/min (Res.2) |
|---------|----------------|--------------|-----|--------|----------------|---------------|
| X | 90 | $300 | $68 | $232 | 20 min | $11.60 |
| Y | 50 | $260 | $77 | $183 | 20 min | $9.15 |
| Z | 80 | $195 | $62 | $133 | 5 min | $26.60 |

**TOC Priority:** Z first, X second, Y last (by T/min on Resource 2)
- 80 units Z × 5 min = 400 min; 90 units X × 20 min = 1800 min; 10 units Y × 20 min = 200 min
- Total: 2400 min (exactly fills constraint)
- **Operating income: $12,858**

**Traditional gross profit priority (Y first, X second, Z last): $5,538**
**Contribution margin priority (X first, Y second, Z last): $5,878**

The difference between the correct and incorrect answer is **$7,320/week** — $380,000/year — from the same resources, same products, same prices. Just different sequencing.

**The decisive test:** T/constraint unit is correct because it measures how fast each product generates cash over the system's only limiting factor. Everything else is irrelevant if there's no bottleneck left to give you more.

### Decision Types Through the TA Lens

**1. Quality Improvement Decisions**
Traditional: fix the product with the highest scrap % or highest unit cost.
TOC: fix the quality problem that is *at or before the constraint* first. A scrap unit at a non-constraint uses only TVC. A scrap unit at the constraint loses one unit of system throughput.

Same example: 4% scrap at Resource 4 (non-constraint); 25% reduction at Resource 1 (non-constraint). Traditional says fix Z (most scrap by units). TOC says fix X first if it frees constraint time. The correct order can be worth $366/week more operating income.

**2. Purchasing/Make-vs-Buy Decisions**
Traditional: compare "make cost" (TVC + allocated labor/OH) to "buy price". Often recommends outsourcing to "save costs."
TOC: does outsourcing free constraint capacity? If yes → calculate the T gained from that capacity, subtract the outsourcing premium. If no → outsourcing only adds cost with no T benefit.

Case in point: outsource a component for $21.75/unit (Resource 1 currently makes it for $2.67). Traditional says save $82.80/week. TOC says Resource 1 has 50 idle min/week anyway — outsourcing *costs* $157.50/week with zero T benefit.

But if outsourcing frees 10 min/week on Resource 2 (constraint): with those 10 min, produce 40 additional units of Product Y, each at $183 T → **+$7,320/week** versus just $40/unit outsourcing cost savings. The outsourcing decision generates a 35% operating income increase. Traditional accounting would have rejected it because "make cost < buy price."

**3. Engineering Change Proposals (ECPs)**
Traditional: ROI = labor savings / tooling cost. Focuses on non-constraint resources.
TOC: does the ECP save time at the constraint? If yes → calculate T increase from constraint capacity freed. If no → reject (do not spend $5,000 to save time at Resource 1 while Resource 2 is the constraint).

**The general principle:** All improvements to non-constraints are mirages unless they free capacity at the constraint or reduce TVC.

### TA Income Statement Format

```
Throughput (Contribution Margin) Income Statement

Revenues                           $300,000
Variable Costs:
  Direct materials        $40,000
  Direct labor (variable)  25,000
  Variable mfg. overhead   20,000
  Less ending FG             (21,250)
  Variable sell & admin.     30,000    93,750
                                      --------
Throughput (Contribution Margin)     $206,250

Fixed Costs:
  Manufacturing mfg. OH             80,000
  Selling and administrative        75,000    155,000
                                              --------
Net Operating Income                           $51,250
```

Compare to GAAP: same period, GAAP shows $71,250 if inventory was built. The $20,000 difference = 5,000 units × $4.00 fixed overhead absorbed into inventory. When that inventory is later reduced, GAAP income drops; TA income stays constant. TA tracks economic reality; GAAP tracks accounting periods.

### Value Days: Tracking Investment Age

Standard inventory accounting reports the *dollar amount* of inventory. Value Days reports how long each dollar has been tied up:

```
Vn = V(n-1) + Σ Value

Where:
  Vn   = value for current period
  V(n-1) = value for prior period
  Σ Value = net value invested or realized this period
```

The formula ages every dollar invested by the number of days it has been in the system. A $100 inventory item held 10 days = $1,000 value days. The same $100 item sold in 1 day = $100 value days. Slow-moving inventory is automatically highlighted without requiring any threshold analysis.

**Inventory Value Days vs. Traditional Inventory Value** (Figure 13-9): Traditional inventory value showed a stable $10-15K for days 1-22, then a modest rise to $15K. Inventory Value Days showed the same flat trend, then exploded to $80K on day 23 — signaling runaway inventory buildup 6 days before traditional metrics even noticed.

**Throughput Value Days:** Same formula applied to orders that are late or missing from a buffer (quality returns, buffer holes). Measures the economic cost of order delays across the system.

**Value Days vs. NPV for investments:** NPV uses discount rates to time-adjust cash flows. Value Days uses cash tied up × time to evaluate the true opportunity cost. For short-term decisions (<1 year), both give similar answers, but Value Days is more intuitive and actionable for operations people.

### Other TOC Operational Metrics

| Metric | Formula | What It Signals |
|--------|---------|-----------------|
| On-Time Delivery | 1 − (late orders weighted by days late / total orders) | Systemic buffer health |
| T per Employee | T / headcount | Revenue efficiency (excludes overhead distortion) |
| Inventory Turns | Variable cost of sales / average inventory | Velocity vs. cost-world turns (which inflate value via overhead) |
| T per OE Dollar | T / OE | How efficiently fixed costs generate throughput |

**Performance Evaluation Rule:** TOC is a team sport. Individual performance evaluation should be mentor-based feedback for improvement, not numerical grading. If a team is downgraded due to one individual's performance, the team is expected to correct the problem. Individual metrics breed individual optimization at the expense of team flow.

---

### Measurement Dilemmas (Chapter 14)

The real-world test of any measurement system: does it *resolve* conflicts or *create* them?

Five tactical objectives every company pursues simultaneously:
1. Decrease inventory
2. Improve quality
3. Increase sales
4. Decrease cost
5. Improve due date performance (DDP)

**The problem:** Each objective is assigned to a functional department. Each department is measured on its objective. The departments then *conflict* with each other:
- Decrease inventory → starves plant → hurts DDP
- Improve DDP → requires more WIP buffer → increases inventory
- Increase sales → requires schedule flexibility → disrupts quality and DDP
- Decrease cost → cuts overtime → hurts quality and DDP

These are not management failures — they are *measurement system failures*. The metrics create the conflict. Fix the metrics, and most of the conflict evaporates.

**Mabin & Balderstone (2000) — 82 TOC case studies worldwide:**
```
On-Time Delivery:       +44% mean improvement
Revenue/Throughput:     +63% mean increase
Combined Financial:     +73% mean increase
Lead Times:             −70% mean reduction
Cycle Times:            −65% mean reduction
Inventory Levels:       −49% mean reduction
```

All five tactical objectives moved in the right direction *simultaneously* under TOC. Not a trade-off — a genuine win in all dimensions.

### Global Metrics: The ROI Hierarchy

The single global metric that unifies everything: **ROI (or RACE — Return on Average Capital Employed)**

```
ROI = (T − OE) / I

Components:
  T   = Revenue − TVC (all directly variable costs)
  OE  = All fixed expenses (labor, overhead, SG&A)
  I   = Inventory + PP&E (investment base)
  
Two sub-measures:
  Profit    = T − OE  (income statement health)
  Investment = Inventory + PP&E  (balance sheet health)
```

**Why ROI and not T alone?** Because you can increase T by also increasing I and OE in equal proportion — no actual improvement. ROI normalizes for investment size and gives the true rate of return on capital deployed.

**The Constraint Is the Primary Relevant Factor for ROI:**
The constraint determines the maximum T the system can generate. Every action, investment, or improvement must be evaluated against its impact on the constraint's output. Otherwise you get the most common management failure pattern:
- Cost reduction project approved (saves $200K at non-constraint)
- Non-constraint now runs faster, builds WIP ahead of constraint
- Constraint doesn't improve, may even get worse from the additional WIP chaos
- Throughput unchanged, Inventory up, OE slightly down
- ROI: unchanged or worse

### Profit Maximizing in TOC

**Level 1: Volume Exploitation**
Maximize the volume that passes through the constraint. Two paths:
1. **Squeeze the CCR** — reduce starvation, downtime, blockage, setups; each recovered minute = additional T at the system's maximum rate
2. **Free products** — products that don't pass through the CCR; can be sold with no constraint cost, pure margin contribution

**Level 2: Rate Exploitation**
Once volume is maximized, choose the *right* product mix. The metric: **Throughput margin per unit of constraint time**.

```
Throughput Margin = Selling Price − Direct Variable Costs (TVC)
T Rate on CCR     = Throughput Margin / CCR minutes required

Priority rule: rank products by T Rate on CCR (descending)
```

Real implementations at Constraints Management Group: T rates per constraint time unit range from $3/min to $20/min across product lines. Wrong product mix = 50-70% of potential T left on the table.

**Break-Even in the Throughput World:**
- Fixed Costs line: flat (OE)
- Total Cost line: Fixed + TVC (rises with volume)
- Revenue line: rises faster than Total Cost if T margin > 0
- Break-even: where Revenue = Total Cost
- **Relevant Range:** up to 100% CCR capacity — the only range where the analysis is valid
- Beyond CCR capacity, the revenue line bends (you can't produce more)

**Implications of the TOC break-even model:**
- Investments that expand the CCR shift the right boundary of the relevant range → potentially large T increase with no new OE
- "Free product" volume (non-CCR products) adds T with only TVC cost, improving break-even without touching OE
- Cost reduction on non-CCR resources moves the Total Cost line slightly, but rarely moves break-even meaningfully

### The Six Local Metrics

Local metrics must: (1) encourage what's in the global interest, (2) provide conflict resolution between local areas, (3) give visible signals to management about local status.

| Metric | Objective | Specific Measures |
|--------|-----------|-------------------|
| **1. Reliability** | Execution compliance to plan/schedule | Service levels (OTD, fill rate), buffer performance, TOC model accuracy |
| **2. Stability** | Pass on as little variation as possible | Drum schedule stability, drum utilization %, non-constraint overloading, late releases |
| **3. Speed/Velocity** | Pass on work as fast as possible | WIP turns, stock turns, cycle time, lead time |
| **4. Strategic Contribution** | Maximize T rate and T volume | Targeted T rate vs. actual, total T, product mix variance |
| **5. Local Operating Expense** | Maximize above metrics with minimal spend | OE/T generation ratio (short-term and long-term relevant range) |
| **6. Local Improvement/Waste** | Point out and prioritize lost opportunities | Reason code analysis, over-green occurrences, stockouts with demand, expedite expenses |

**Metric 1: Reliability in Detail**

Time buffers have 10 zones (5 "Yet to Be Received" + 5 "Received"):

*Yet to Be Received (at drum):*
- **Early (LB):** Work order in transit, on its way — no action needed
- **Green (G):** Hole in buffer, but still safe — monitor
- **Yellow (Y):** Deeper hole — get attention of buffer manager
- **Red (R):** Deepest safe hole — drum schedule will be disrupted if no action
- **Late (DR):** Drum schedule already disrupted by this work order's absence

*Received (at drum):*
- **Early-Received (LB):** Arrived well ahead of schedule — standards may be overstated (pad)
- **Green-Received (G):** Arrived with comfortable time to spare
- **Yellow-Received (Y):** Arrived with moderate time to spare
- **Red-Received (R):** Arrived with little time — at risk of disrupting drum
- **Late-Received (DR):** Arrived after scheduled drum processing — already caused disruption

**~20% red arrivals is a healthy system** — it signals the buffer is being used, not idle. Zero red = buffer is too large (wasted capital). >30% red = buffer is too small (or upstream problems).

Reason codes are mandatory for Late, Red, and Early zone arrivals. The reason codes feed the POOGI cycle (Pareto analysis → targeted improvement → buffer reduction → more system responsiveness).

Stock buffers (for MTA/replenishment) use a 5-zone system:
```
Dark Red (OUT) → Red (Expedite) → Yellow (Rebuild) → Green (OK) → Light Blue (Too Much)
```

**Metric 2: Stability in Detail**

Drum utilization = time used for T / available time = 100% − (starvation + overproduction waste + downtime + blockage + poor mix)

Five causes of drum capacity loss:
1. **Starvation** — drum runs out of upstream material; fix by rope timing
2. **Unnecessary production** — making what isn't needed yet; fix by subordinating to demand
3. **Downtime** — unplanned breakdowns; fix with preventive maintenance
4. **Blockages** — downstream can't accept output; fix with buffer space
5. **Poor T rate product mix** — making low T/CCR products instead of high ones; fix with pricing or market strategy

**Roadrunner Work Ethic (TOCICO definition):** "If there is work available start it immediately; if there is more than one work-order/task in queue choose the one with the highest system-priority; work at full speed without stopping until the work is completed; produce zero defects and pass the work on immediately; if there is no work available stay idle."

The roadrunner ethic eliminates *local efficiency metrics* (keeping busy) in favor of *system flow metrics* (moving constraint product fast).

**Metric 3: Speed/Velocity**

Cycle time = time released material spends within an area (not the standard machine/labor process time). Measuring cycle time instead of utilization:
- Encourages roadrunner behavior (move work fast, don't batch)
- Limits WIP (high WIP = long cycle time, which shows immediately in the metric)
- Discourages early releases (early release = more WIP ahead of constraint = less protection when needed)

**Metric 4: Strategic Contribution (Variance Analysis with TOC)**

Four components:
1. **Throughput Dollar Variance** = budgeted selling price minus budgeted variable costs for a product family vs. actual selling price and actual variable costs
2. **Product Mix Volume Variance** = budgeted volume of the product family vs. actual volume sold at the standard T rate
3. **Constraint Rate Variance** = standard constraint rate (planned time) for the product vs. actual constraint time at budgeted T dollars
4. **Throughput Dollar Variance** = selling price minus variable costs per product

This variance analysis is *forensic* — it tells you how well you exploited the constraint in hindsight. The goal is forward-looking: anticipate constraint exploitation opportunities before the period closes.

**Metric 6: Local Improvement/Waste**

Buffer management provides the raw data. Reason code analysis over time:
- Reason codes for late/red arrivals → Pareto analysis → highest-frequency cause gets a kaizen or Six Sigma event
- Early arrivals (beating standard) → standards are inflated → update routings, reduce rope, reduce buffers
- Over-green stock → too much inventory of that SKU → reduce target level
- Stockout with demand → most damaging metric → immediate investigation

The beauty of reason codes: improvement is always directed at the *highest constraint on system reliability*, not on what looks biggest from a cost perspective. A 5-minute setup reduction at a non-constraint is worthless. The same 5-minute reduction at the CCR may be worth thousands per week.

### The Five Questions for Every Buffer

Apply these five questions to every buffer (time, stock, capacity) on a daily/weekly basis:

1. What is the condition of the orders? Are they on time or late? Are the replenishment/ASR buffers healthy?
2. If they are late, is the trend getting worse or better?
3. If it's getting worse, what is the recovery plan?
4. Is the recovery plan effective?
5. What preventive measures are in place to keep the root issue from recurring?

**These questions replace** the conventional approach of periodic management reviews with pre-prepared PowerPoint decks. The buffer board answers questions 1 and 2 in real time. Questions 3-5 require human judgment and follow-through — this is where management adds value.

### Case Study: LeTourneau Technologies (ASR vs. MRP)

Two manufacturing campuses (Longview and Houston), same complexity, same product type, same boom market (2005-2008):

**Longview (ASR + partial DBR):**
- Revenue grew >300% ($400M+ increase)
- Inventory grew only 80% (proportionally 4× lower than revenue)
- Service levels maintained throughout boom

**Houston (traditional MRP):**
- Revenue grew at the same rate as Longview initially
- Inventory grew at nearly the same rate as revenue (no decoupling)
- When market cooled in 2008: massive inventory liability exposure

**Key insight:** When boom markets end, the MRP plant faces double risk — revenue drops AND inventory that was built to forecast (not to real demand) creates write-offs. The ASR plant has much less inventory because it was pulling from actual demand signals, not pushing from forecasts.

**Vertically Integrated Supply Chain Case Study (Chapter 14):**
Starting in 2004, with ASR + DBR implementation on a $260M vertically integrated manufacturer:
- Revenue grew to $1.2B by 2008 (4.6× in 4 years)
- RACE improved from <5% to >22%
- Achieved by exploiting market opportunity that competitors could not respond to — because TOC had already reduced lead times and built the right inventory in the right places

**The enabling factor:** Measurement system visibility. Buffers at control points gave real-time status of the entire supply chain to all management. The five questions replaced hundreds of manual workarounds and subsystems.

### Sales vs. Operations: The Classic Conflict Cloud

This is the most common measurement conflict in manufacturing organizations. It stems directly from misaligned metrics.

```
[A: Maximize Throughput of the organization]
         /                    \
[B: Increase Sales]    [C: Effectively flow product through plant]
         |                         |
[D: Take the order—         [D': Don't take the order—
   disrupt the schedule]        maintain the schedule]
              ↕ CONFLICT
```

**Sales department metric:** revenue, booked business, commissions → drives D (take every order)
**Operations department metric:** DDP, schedule stability, utilization → drives D' (protect the schedule)

Both departments are doing exactly what they're measured to do. The conflict is in the measurement design, not in the people.

**Resolution with constraint visibility:** If the constraint is the market (most common TOC insight), then taking every order is correct — the schedule should flex. If the constraint is internal capacity, then operations is right to protect the CCR schedule. The conflict cloud *dissolves* once you know where the constraint is, because both sides agree the goal is to maximize T.

Buffer Management gives everyone the same real-time view — Sales knows the actual load on the CCR before promising delivery dates; Operations knows which expedites are genuinely necessary vs. wishful thinking from Sales.

---

---

*See also: [[06-distribution-and-supply-chain|Distribution and Supply Chain]], [[08-thinking-processes|Thinking Processes (TP)]]*
