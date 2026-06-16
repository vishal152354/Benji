# Distribution and Supply Chain

*(Chapters 11-12: Amir Schragenheim, Chad Smith & Carol Ptak)*

Distribution chains have their own distinct pathologies. The TOC solution here is one of the most counterintuitive in the entire framework.

### The Distribution Problem: Why Traditional Systems Fail

**The Natural Tendency for Push Behavior:**
Every manufacturer/distributor wants stock close to the consumer — at the retail shelf. This forces large inventories at each downstream location, each independently forecasted. The result:

| Location | Demand Variability | Forecast Accuracy |
|----------|--------------------|-------------------|
| Single retail location | High (individual item) | Poor |
| Regional warehouse (10 retailers) | Medium | Better |
| Plant/Central Warehouse (all) | Low (aggregated) | Good |

**The Four Fallacies of Forecasting (Amir Schragenheim):**

1. **Fallacy of Disaggregation** — More disaggregated data = higher variability per element. 100 retail locations each ranging 10-25 units/day aggregate to 1000-2500 total, but the plant-level answer is 1650-1850. Forecasting at retail level is always more inaccurate.

2. **Fallacy of the Mean** — Stocking to the average demand means stockouts ~50% of the time. To achieve 95% service level, you need average + 1.645 standard deviations. Very few managers understand standard deviations in operational context.

3. **Fallacy of the Variance** — Even when averages and SDs are known, most ERP systems present only one number (the average), hiding the variance entirely.

4. **Fallacy of Sudden Changes** — An article about cranberry juice preventing cancer (or causing it) can instantly collapse or spike demand for that SKU in ways no forecast can anticipate. The more volatile the market, the worse any forecast.

**The Bullwhip Effect:** Small demand fluctuations at retail amplify into huge swings at the factory because each link in the push chain orders based on local forecasts + safety stock. Each link buffers independently, amplifying variability upstream. Result: simultaneous stockouts AND excess inventory at different nodes for the same SKU.

### The TOC Distribution/Replenishment Solution

*(TOCICO Dictionary definition): "A pull distribution method that involves setting stock buffer sizes and then monitoring and replenishing inventory within a supply chain based on the actual consumption of the end user, rather than a forecast."*

**Core Principle:** Aggregate inventory at the *highest level* (PWH/CWH), replenish downstream based on actual consumption, not forecast.

**Six Implementation Steps (Chapter 11):**

**Step 1: Aggregate Stock at PWH/CWH**

Keep most inventory at the Plant Warehouse (PWH) / Central Warehouse (CWH). Local shops carry small buffers. The aggregation effect reduces total system inventory while improving availability everywhere.

Push chain: large buffers at shops, small buffer at PWH
Pull chain: small buffers at shops, large buffer at PWH (Fig. 11-3)

Regional Warehouses (RWH) can sit between PWH and shops when transport time is long — they're just intermediate aggregation points with the same logic applied.

**Step 2: Set Buffer Sizes**

```
Initial Buffer at Consumption Point = Average Daily Demand × Replenishment Lead Time × Safety Factor

Safety Factor at retail = 2.0 (high variability, far from source)
Safety Factor at PWH = 1.5 (aggregated demand, more predictable)

Replenishment Lead Time (TOC definition) = Time from consumption until 
replacement arrives at point-of-sale (includes order lead time + 
production lead time + transportation lead time)

Note: TOC starts counting replenishment time from the moment of CONSUMPTION,
not from the moment of reorder (unlike traditional min-max systems).
```

**Step 3: Increase Replenishment Frequency**

Instead of large weekly orders: replenish daily what was consumed yesterday. This:
- Reduces average inventory at consumption points by 80%+
- Improves availability (stockouts of cheetah items become rare)
- Frees cash that can be reinvested in product variety (more SKUs available)
- Cost concern: higher shipping frequency costs more, but TOC says compare T increase (from fewer stockouts) against the extra shipping TVC — in most cases T gain >> shipping cost

**Step 4: Buffer Status and Priority (Traffic Light System)**

```
Buffer Penetration = (Buffer Size - Stock Available) / Buffer Size × 100%

Stock Available = On-hand + In-transit + On-order (all pipeline inventory)

Green (<33%): Inventory high. Order next replenishment normally.
Yellow (33-67%): Adequate. Order normally; expedite if transit is slow.
Red (67-100%): At risk of stockout. EXPEDITE. Issue urgent order.
Black (100%): STOCKED OUT. Every hour = lost sales. Emergency.
```

**Step 5: Virtual Buffer Penetration (VBP)**

The breakthrough concept from Inherent Simplicity (Amir Schragenheim). For any SKU at any node in the supply chain, the *virtual stock* = aggregated physical stock at that node plus all downstream nodes.

```
VBP at PWH = Missing units / Buffer Size at PWH
             Where: Missing = Buffer Size - (PWH stock + all downstream stock + all in-transit)

VBP at Shipment = Status seen from the perspective of the next downstream node
```

This gives every actor in the supply chain the same aligned priority signal:
- **Warehouse Manager**: VBP at his location shows what's urgently needed
- **Transportation Manager**: VBP of each shipment shows which shipments need expediting
- **Plant Manager (PWH)**: VBP at PWH includes all downstream stock → full system view → production priorities reflect actual end-consumer needs, eliminating the need for forecast

**Step 6: Dynamic Buffer Management (DBM)**

Same algorithm as MTA. Buffers that stay green too long → reduce by 33%. Buffers that stay red → increase by 33%. Cooling period: one replenishment time after any change.

Three rules for when to use DBM vs. manual adjustment:
- Gradual unpredictable changes → use automatic DBM
- Large unpredictable sudden changes → use DBM to flag, manual adjustment for size
- Large predictable sudden changes (seasonality) → use Seasonality module, disable DBM

### SKU Classification: Cheetahs, Regular Items, and Elephants

The most actionable supply chain insight from Chapter 11:

**Cheetah Items** — Very fast movers relative to their stocked inventory. High turnover. Most likely to stockout. When you ask a retailer "how many stockouts did you have?", they report 2-3%. Ask customers "did you find what you wanted?", they report 10-15%. The gap is due to cheetah stockouts — the items most likely to be bought are the ones most likely to be out of stock.

**Elephant Items** — Slow movers. Items the retailer bought that aren't selling. They consume shelf space, cash, and attention that could go to cheetahs.

**The Elephant Trap:** Retailers invest massive effort promoting elephants (they're "on sale") while stockouts of cheetahs cause the real revenue loss. In fashion: if a cheetah item sells out in two weeks of an eight-week season, you've lost 3x the initial purchase quantity in potential sales.

**Classifying by ROI (Return on Investment for each SKU):**

```
ROI (per SKU) = Annual T of SKU / (TVC/unit × Buffer Size) × 100%

Where: T = Selling Price - TVC (per unit)
       Buffer Size = the inventory investment needed to support availability
       
This gives: Annual Throughput generated per dollar of inventory investment
```

| Classification | Criterion | Management Action |
|----------------|-----------|-------------------|
| **Star Items** | Top 10% ROI | Stock everywhere; expand to more locations |
| **Regular ROI** | Middle | Maintain standard buffers |
| **Black Holes** | Bottom 20% ROI | Candidate for elimination; reduce investment |

Note: Cheetah (high turns) ≠ Star (high ROI). Item20 in the book example is a cheetah AND a black hole because it has extremely low throughput per unit (price 100, TVC 99, T = $1). Turn-based and ROI-based classifications give different and complementary information.

### Managing Seasonality: Sharp Demand Changes (SDCs)

DBM cannot handle sudden large changes in demand — it reacts too slowly. These situations are called *Sharp Demand Changes (SDCs)*. There are two types:

**Pull Seasonality** (environment-driven):
- Seasons affecting consumption (summer/winter items)
- Holidays or geographic events

**Push Seasonality** (organization-driven):
- Promotions (price cuts creating demand spikes)
- Known price increases (customers stock up before effective date)
- Financial period-end selling (quarterly quotas causing end-of-quarter spikes)

**Handling an SDC (Sudden Demand Increase):**
1. **Stock Buildup**: Order extra inventory = (new buffer level - current buffer level) before SDC starts. For manufacturers, plan batches ahead of time since max production per replenishment cycle may be limited.
2. **Disable DBM (cooling period)**: Stop automatic DBM during the transition to prevent false signals.
3. **Back to Normal**: After SDC ends, use DBM again with the (lower) new buffer level.

**Identifying an SDC:** If one month's sales are >2× the monthly average in prior years, treat it as an SDC rather than DBM territory. DBM can handle gradual changes or changes up to ~50% in one replenishment period. Beyond that, manual SDC management is required.

### Initial Buffer Sizing Guidelines (Chapter 11)

```
For PWH/CWH (manufacturing environment):
  = Current quoted production lead time (post-TOC implementation, typically halved)
  × Average daily demand
  × Fluctuation factor 1.5

For Distribution Points (retail/regional WH):
  = Transportation time + small order lead time
  × Average daily demand
  × Fluctuation factor 2.0

Adjust for delivery frequency: daily delivery → smaller buffer; 
weekly delivery → larger buffer (proportional to delivery interval)
```

**Real Results (Chapter 11, from Inherent Simplicity implementations):**
- 40% increase in sales
- 50% reduction in inventory investment
- Inventory turns improved by 2.8×
- Achieved within 3 months

---

### Integrated Supply Chain: Actively Synchronized Replenishment (ASR)

*(Chapter 12: Chad Smith and Carol Ptak)*

ASR is the TOC solution to the core dilemma in complex manufacturing supply chains: **the conflict between predictability (use MRP/forecasts) and agility (use pull/consumption-based replenishment)**.

```
Conflict Cloud (Fig. 12-1):
[A: Maximize company performance]
[B: Effectively plan, strategize, identify problems] → [D: Focus on predictability/forecast]
[C: Minimize exposure to variability/volatility]   → [D': Focus on agility/pure pull]
CONFLICT: D and D' seem irreconcilable

MRP solves for D but creates D' problems.
Pure Lean/pull solves for D' but creates D problems (no BOM visibility).
ASR dissolves the conflict.
```

**Why MRP Cannot Meet Today's Challenge:**

| MRP Attribute | Organizational Effect |
|---------------|----------------------|
| Uses forecast as demand input | Part planning based on inaccurate forecast; wrong items overproduced |
| Pegs BOM to lowest level on single forecast change | One change creates cascading priority conflicts and material diversions |
| Releases work orders without component availability check | MOs released but can't start; WIP piles up, priorities constantly changing |
| Fixed lead times for parents regardless of cumulative lead time | MOs with impossible achieve dates; component shortages cause chaos |
| Fixed reorder quantities and safety stock | Doesn't adapt to actual demand or seasonality |

Three rules of forecasting: (1) Forecasts are always wrong. (2) The more detailed, the more wrong. (3) The further out, the more wrong.

**The Five ASR Components:**

**1. Strategic Inventory Positioning**

The first question is NOT "how much inventory?" but "WHERE should inventory be positioned to provide the best protection?"

Factors that determine buffer placement:
- **Customer Tolerance Time** — How long will the customer wait before going elsewhere?
- **Variable Rate of Demand** — Potential for demand spikes at specific BOM levels
- **Variable Rate of Supply** — Disruption risk at specific suppliers or manufacturing steps
- **Inventory Flexibility and Product Structure** — The aggregate BOM (all BOMs across all products) identifies where common components appear. Buffering a common component compresses lead times for many parents simultaneously.
- **Bullwhip Protection** — Critical operational areas with limited capacity or quality sensitivity need protection from upstream/downstream variability

**BOM Decoupling:** Strategic buffers at key BOM positions absorb variability and prevent it from propagating up or down the BOM. This is called *BOM decoupling*. Decoupled positions compress the *ASR Lead Time* — the longest unprotected leg in the BOM.

```
ASR Lead Time = Longest cumulative unprotected sequence in the aggregate BOM

Example (Fig. 12-9):
Part 20Z1 BOM: Manufacturing lead time = 4 days; Cumulative = 31 days
When 501P is buffered (20 days lead time), ASR lead time drops to 24 days
When 408P is also buffered (15 days), ASR lead time drops to 21 days
When 302 is buffered (2 days), ASR lead time drops to 11 days

Each strategic buffer position shortens the realistic lead time for downstream items.
```

Typically: <20% of purchased parts and <10% of manufactured parts warrant strategic replenishment buffers.

**2. Dynamic Buffer Level Profiling and Maintenance**

Buffer profiles group parts that behave similarly. Group traits: Lead Time (Long/Medium/Short), Make or Buy, Supply Variability (H/M/L), Demand Variability (H/M/L). Individual traits: Average Daily Usage (ADU), Fixed Lead Time, Order Multiples, Min/Max Order Quantity, Seasonality.

ASR uses a **5-zone color system** (vs. TOC distribution's 4-zone):
```
Light Blue (Overstocked): Take no action, let it sell down
Green (OK): Normal — on-hand averaging in lower half of green is the healthy state
Yellow (Rebuild): Replenish now — buffer is dropping toward red
Red (Expedite): High priority — stock depleting fast
Dark Red (Out/Black): STOCKED OUT — every hour = lost sales
```

Note: companies know buffer profiles are calibrated correctly when on-hand (not available stock) averages in the *lower half* of the yellow zone.

**3. Dynamic Buffers**

Buffer levels adapt over a rolling time horizon (3-12 months depending on environment) based on actual consumption. *Planned adjustments* — manually driven by business intelligence (promotions, product ramp-up/ramp-down, seasonality) — can override the dynamic algorithm. The combination of dynamic adaptation and planned adjustments means ASR buffers follow both gradual trends and anticipated jumps.

**4. Pull-Based Demand Generation**

ASR triggers replenishment from *available stock* (not on-hand stock):

```
Available Stock = On-Hand Inventory + Open Supply Orders - Demand Allocations

Demand Allocations = all firm sales orders + future demand spikes meeting specific criteria

Key: replenishment orders generate when Available Stock enters rebuild (yellow) zone
     NOT when on-hand drops to a reorder point
```

**Decoupled Explosion:** When MRP explodes a BOM, it cascades all the way down. ASR's explosion stops when it hits a buffered component (a buffer position). That buffer manages itself independently. This eliminates the tsunami wave (bullwhip nervousness) that propagates through traditional MRP.

**Material Synchronization:** ASR tracks which component supply orders are out-of-phase with parent work order demand allocations. It flags mismatches *before* orders are released to the floor, allowing planners to act proactively rather than expediently.

**5. Highly Visible and Collaborative Execution**

Every supply chain actor sees the same color-coded priority signals. The available stock position relative to buffer zones determines execution priority universally — for buyers, planners, shop floor, transportation, and external suppliers. This replaces: hundreds of MRP reschedule messages, expedite lists based on past-due dates, and competing priority schemes across departments.

**ASR vs. MRP Summary:**

| Dimension | MRP | ASR |
|-----------|-----|-----|
| Demand signal | Forecast/plan (push) | Actual consumption (pull) |
| Buffer positions | Safety stock everywhere | Strategic decoupling points only |
| Explosion | Full BOM cascade on every change | Stops at buffered positions |
| Priority | Due date | Buffer zone color (available stock) |
| Seasonality | Forecast-based | Planned adjustments + dynamic buffers |
| Lead time | Fixed manufacturing or cumulative lead time | ASR lead time (unprotected BOM leg) |
| Bullwhip | Amplifies variability | Dampens variability at each buffer |
| Complexity trend | Worse as variety/volatility grow | Better (more buffers = more decoupling) |

### DBR Real-World Results

*(Mabin & Balderstone, 2003 — analysis of 80+ implementations)*

| Metric | Mean Improvement |
|--------|-----------------|
| Lead time | 70% reduction |
| Cycle time | 65% reduction |
| Due date performance | 44% improvement |
| Inventory | 49% reduction |
| Revenue | 83% increase |
| Profitability | 116% increase |

These results are from diverse industries (manufacturing, services, healthcare, government) and represent actual reported outcomes, not projections.

---

---

*See also: [[05-drum-buffer-rope-manufacturing|Drum-Buffer-Rope (DBR) and Manufacturing]], [[07-performance-measures|Performance Measures]]*
