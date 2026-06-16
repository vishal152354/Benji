# Drum-Buffer-Rope (DBR) and Manufacturing

DBR is TOC's production scheduling solution. It is the direct application of 5FS to factory floors.

### The Mental Model

Imagine a line of Boy Scouts hiking in single file. The line stretches and breaks because scouts walk at different speeds. The solution: find the slowest scout (the constraint), put them at the front of the line, tie a rope between the scout at the back and the slowest scout (so the back can't get ahead), and use the rope length as the safety buffer. Now the line stays together.

In manufacturing:
- **The Drum:** The constraint resource — sets the beat/pace for the whole factory
- **The Rope:** The mechanism that ties material release at the front of the plant to the drum's schedule (prevents building WIP ahead of the bottleneck)
- **The Buffer:** Protective inventory placed *just in front* of the bottleneck, sized to protect the drum from starvation due to upstream variability

```
Raw Material → [Non-Bottleneck Operations] → [BUFFER] → [DRUM/Bottleneck] → [Downstream Ops] → Shipping
                      ↑                                        |
                      └────────────────── ROPE ────────────────┘
                      (Material release rate = Drum output rate)
```

### The Three Key Insights of DBR

**1. Protect the Drum at all costs.** The bottleneck idle minute = a minute of system throughput lost forever. So place a time buffer (inventory) before it to absorb upstream variability. The buffer size is not about efficiency — it's about *insurance*.

**2. Starve non-bottlenecks.** Deliberately limit the release rate of raw materials to match the drum's consumption rate. This feels wrong to efficiency-minded managers ("why aren't we running these machines?") but is correct: excess WIP before the bottleneck creates chaos, obscures priorities, increases lead time, and ties up cash.

**3. Non-bottleneck utilization is *not* a meaningful metric.** A non-bottleneck working at 70% utilization may be doing exactly the right thing. A non-bottleneck at 95% utilization may be generating WIP that will sit for weeks because the bottleneck can't keep up.

### OPT Nine Rules (Goldratt & Fox, 1986)

The precursor to DBR. These rules still represent the clearest statement of TOC's manufacturing logic:

1. Balance *flow*, not capacity
2. Utilization of a non-bottleneck resource is determined by a constraint of the system, not by its own potential
3. Utilization and activation of a resource are not the same thing
4. An hour lost at a bottleneck is an hour lost for the total system
5. An hour saved at a non-bottleneck is a mirage
6. Bottlenecks govern both throughput and inventories
7. The transfer batch may not, and many times should not, equal the process batch
8. The process batch should be variable, not fixed
9. Schedules should be established by looking at all constraints simultaneously

Rules 4 and 5 together are the most violated rules in manufacturing. Rule 7 is the insight that allows cutting lead times without sacrificing machine utilization.

### Flow-Centric vs. Resource-Centric Management (Chapter 8, Srikanth)

**Resource-Centric View (Wrong):** Each resource should be maximally utilized. Idle machines = waste. This is the cost-world default.

**Flow-Centric View (Correct):** Material should flow through the factory as fast as possible. Some resources being idle is necessary and healthy to enable this flow.

Evidence:
- Henry Ford's River Rouge plant (1926): 81 hours from raw iron ore to finished automobile. Ford achieved this by making flow the priority, not machine utilization.
- Toyota Production System: "make only what is needed, when it is needed, in the amount needed" — pure flow focus
- DBR: explicit mechanism to implement flow priority

**Goldratt's 4 Principles of Flow** ("Standing on the Shoulders of Giants," 2009):
1. Improving flow (reducing lead time) is the *primary* objective of operations
2. Translate this to a practical mechanism that prevents local overproduction (= DBR, Kanban, etc.)
3. Abolish local efficiency measures that conflict with flow
4. Establish a focused process of ongoing improvement to balance flow

**Capacity Categories in DBR:**
- **Productive Capacity**: capacity required to meet market demand
- **Protective Capacity**: capacity above productive, needed to restore buffers after Murphy (variability) strikes. This is NOT waste — it is insurance.
- **Excess Capacity**: above both productive and protective. Can be used for additional sales or eliminated.

Non-CCR resources should have *protective capacity*. Eliminating protective capacity by cutting headcount or "right-sizing" non-bottlenecks turns them into new constraints.

### Full DBR Mechanics: The Drum, Buffer, and Rope

*(Chapter 8, Srikanth — the authoritative DBR source)*

**The Drum:**
The CCR (Capacity Constraint Resource) sets the pace. The drum schedule is a finite-capacity schedule of the CCR — not a schedule for every resource in the plant. It specifies:
- Which products to process at the CCR
- In what sequence
- At what times

CCR Identification: Construct the load profile for each resource. The CCR is the resource with load closest to (or exceeding) 100%.

**DBR Example (Table 8-1, Chapter 8):**

| Resource | Load (%) | Status |
|----------|----------|--------|
| R1 | 94% | **CCR** |
| R2 | 82% | Non-CCR |
| R3 | 77% | Non-CCR |
| R4 | 88% | Non-CCR |

R1 at 94% load is the CCR. It's not at 100% — but it's the weakest link. Any disruption at R1 directly impacts throughput.

**The Buffer:**
Time buffer placed BEFORE the CCR. Size = function of variability and desired protection level.

```
Buffer Sizing Curve:
  - Start: half of current production lead time (typical initial size)
  - Target: "Optimal" range — enough red orders that buffer is meaningful,
    but not so many that buffer is inadequate
  - Rule: ~10% of all orders should be in the red zone
  - >15% red: buffer too small → increase
  - <5% red: buffer too large → reduce
```

**The Rope:**
Material release schedule tied to the drum. Raw materials are released to the shop floor exactly one buffer-length of time before the CCR needs them.

```
Release Time = CCR Processing Time - Buffer Length

Example: CCR processes Order A on Day 10
         Buffer length = 6 days
         Release raw materials for Order A on Day 4
```

The rope prevents WIP buildup upstream of the CCR. Without it, local efficiency measures cause upstream resources to produce as fast as possible, flooding the buffer and obscuring priorities.

**DBR Schedule Control Points:**
Not every resource needs a detailed schedule. Only:
1. **Material release** — the rope
2. **The CCR (Drum)** — detailed schedule
3. **Divergence points** — where the same material becomes different products (V-plant characteristic)
4. **Assembly/convergence points** — where components combine (A-plant characteristic)
5. **Shipping** — when finished goods must be ready

Everything between these control points is managed by *FIFO* with buffer zone color as the override mechanism.

### Buffer Management in Production

Three zones, identical to project buffers:

```
Green (front 1/3 of buffer): Normal. No action.
Yellow (middle 1/3): Watch. Prepare upstream to accelerate if needed.
Red (back 1/3 + empty): Act now. Rush upstream to replenish. Protect the drum.
```

**Corrective Actions by Zone:**
| Zone | Action |
|------|--------|
| Green | Monitor only |
| Yellow | Expedite upstream; alert for potential overtime |
| Red | All of: overtime, batch splitting, overlapping operations, alternate routing, outsourcing |

**Red Order Target:** ~10% of all active orders should be in the red at any time. This indicates the buffer is doing its job — absorbing variability without being so large it masks real problems. If you never have red orders, the buffer is too large (waste of WIP). If you frequently have >15% red, the buffer is too small.

**Buffer Holes:** Material that has been released to the shop floor but has not yet reached its buffer position. Buffer holes represent demand for expediting — something upstream needs to be accelerated to fill the hole before the CCR reaches that work.

Production priorities are set by buffer zone color, not by due dates or FIFO. A red-zone order jumps to the front of every upstream queue.

### VATI Plant Analysis

*(Chapter 8, Srikanth — definitive treatment)*

Every factory can be classified by its Product Flow Diagram (PFD). The PFD shows how material flows from raw material to finished goods, including which resources process which materials. VATI classification is derived from the PFD shape.

**V-Plant:**
- **Structure:** Few raw materials → many end products. The PFD diverges like the letter V. Capital-intensive; uses same equipment to produce many different outputs.
- **Primary Problem:** "Robbing" — a divergence point resource processes material for Product A when it should be saving capacity for Product B. Once committed, it's very hard to reverse.
- **Concerns:** Large finished goods inventory, poor due-date performance, "feast or famine" end products
- **Schedule Control Points:** Material release, divergence points, CCR, shipping
- **DBR Application:** Drum controls the divergence point. Must schedule which product to run BEFORE the decision can be "stolen." Strict subordination of non-CCR resources. Use assembly buffers at key divergence points to prevent premature commitment.
- **Examples:** Steel mill (raw steel → many products), paper mill, glass manufacturing

**A-Plant:**
- **Structure:** Many components converge into assemblies. PFD converges like the letter A. Component parts are often unique to specific end-items.
- **Primary Problem:** Assembly shortages. An assembly can't be completed because ONE component is missing. The "feast or famine" syndrome: many components ready, one late, whole assembly late.
- **Concerns:** Expediting, wandering bottlenecks (component shortages shift the apparent constraint), component-level overproduction while assemblies are blocked
- **Schedule Control Points:** Material release (each component), assembly points, shipping, physical constraint
- **DBR Application:** Buffer before EACH assembly point protects the assembly date. Constraint is the CCR in the longest component chain. The key is ensuring no component shortages at assembly — subordination means *all* component flows must align to the assembly schedule.
- **Examples:** Aerospace assembly, custom machinery manufacturing, automobile assembly

**T-Plant:**
- **Structure:** Common components/subassemblies diverge at assembly into a vast number of end items. The T shape: narrow base (common parts), wide top (end item variety).
- **The Math:** If there are 6 common component types each with 4 variations, there are potentially 4^6 = 4,096 different end-item configurations.
- **Primary Problem:** "Stealing" — a common component is assembled into the wrong end-item, leaving another end-item short. Unlike V-plants where stealing is upstream, T-plant stealing happens at assembly. The thief is a well-intentioned worker who assembles components into a finished product that is NOT urgently needed, consuming components that ARE urgently needed elsewhere.
- **Concerns:** Poor customer service despite adequate total component inventory, "can't find the right combination," large FG inventory of wrong products
- **Schedule Control Points:** Material release, divergence points, convergence (assembly) points, physical constraint
- **DBR Application:** Drum controls the common component bottleneck. BM must prevent assembly of non-urgent configurations. The buffer status of the END ITEM drives assembly priority — don't assemble until the end item's buffer status demands it.
- **Examples:** Computer assembly (common chips → many SKUs), custom furniture (common wood → many configurations), consumer electronics

**I-Plant:**
- **Structure:** All parts follow the same routing through all resources in a fixed sequence. No divergence, no assembly. PFD is a straight line like the letter I.
- **Primary Problem:** None of the above — just straightforward bottleneck identification.
- **CCR Location:** The resource with highest load. Easy to identify.
- **DBR Application:** Classic textbook DBR. Drum = CCR. Buffer before CCR. Rope = material release schedule.
- **Examples:** Chemical processing, food processing, print shops

**Real Plants:** Most real plants are combinations (AT-plant, TV-plant, etc.). The combination tells you which problems to expect. Start with the dominant characteristic.

**Wandering Bottlenecks:** When the apparent constraint shifts from resource to resource, it is almost always caused by management actions in response to efficiency metrics — NOT by product mix changes. Resources with high utilization metrics get managers' attention, who expedite work to keep them busy, which creates upstream shortages, which starves other resources, creating apparent new bottlenecks. Root cause: local efficiency measures creating perverse incentives. Solution: eliminate local efficiency metrics, use buffer status as the only priority signal.

### Simplified DBR (S-DBR) for Make-to-Order

Traditional DBR requires a detailed finite-capacity schedule of the CCR. S-DBR (Schragenheim & Dettmer, 2000) challenges this assumption entirely.

**The Core Insight:** In most MTO environments, the market *is* the primary constraint. The CCR almost always has enough capacity. The real problem is synchronization and flow. When the CCR isn't really a binding constraint, you don't need to schedule it in detail — you need to manage its load.

**S-DBR's Four Mechanisms:**

**1. Production Buffer** — A single time buffer covering the entire shop floor from material release to shipping. Size = half of current production lead time. Everyone on the floor uses the buffer status (green/yellow/red) as their priority signal.

```
Elements of Lead Time in S-DBR:

[Order wait (prerelease)] → [PRODUCTION BUFFER] → [Transport to customer]
                           Green | Yellow | Red
                           
Orders become RED when not completed at 67% of buffer consumed.
```

**2. Load Control via Planned Load** — The *planned load* is the accumulation of derived load on the CCR from all firm orders (released and awaiting release) within a planning horizon. It is NOT a detailed schedule — it's a load estimate.

```
Safe Date Formula:
  Safe Date = Planned Load End Date + ½ × Production Buffer

Order Release Date = Safe Date - 1 full Production Buffer

(Logic: half the buffer gets the order to the CCR; half protects from CCR to completion)
```

The planned load end date is the first opening in the load chart. Safe date is that date plus half the production buffer.

**3. Capacity Reservation** — For "special" fast-delivery orders (strategic customers, rush orders), reserve a fixed percentage of CCR capacity. Example: if 25% of CCR capacity goes to specials, base planned load calculations on 75% of CCR capacity for regular orders.

```
Reserved capacity rules:
- Specials compete via BM color, not calendar dates
- CCR doesn't divide time into segments — it serves whoever is reddest
- Reservation is a planning limit, not a physical partition
```

**4. Buffer Management (BM)** — Once an order is released to the floor, the only control mechanism is BM. The buffer status formula for S-DBR:

```
Buffer Status (%) = (Buffer Size - Remaining Time) / Buffer Size × 100%

Example: Buffer = 8 days, order due in 5 days → Buffer consumed = (8-5)/8 = 37.5% → YELLOW
```

Green (<33%): No action | Yellow (33-67%): Make plans | Red (>67%): Execute immediately

**S-DBR Buffer Management Example (from Chapter 9):**

| Order | Buffer Size | Days Remaining | Buffer Status (%) | Color |
|-------|-------------|----------------|-------------------|-------|
| A1 | 8 days | 5 days | (8-5)/8 = 37.5% | Yellow |
| B1 | 6 days | 3 days | (6-3)/6 = 50% | Yellow |
| C1 | 8 days | 10 days | (8-10)/8 = -25% | Green (above) |
| D1 | 35 days | 8 days | (35-8)/35 = 77.1% | **RED** |

Process D1 first. D1 is red despite having 8 days remaining because its buffer assumes 35 days of processing.

**When S-DBR Does NOT Fit:**
1. **Sequence-dependent setups** where the setup time between products varies enormously (e.g., a paint line where sequence determines cleaning time). If going through the full product cycle is a significant fraction of lead time, S-DBR is problematic because BM can't easily show priorities that respect sequence constraints.
2. **Very high touch-time ratio** — touch time >10% of production lead time (>20% when S-DBR is running). When touch time dominates, the environment is more like CCPM multi-project. Schragenheim and Walsh (2002) draw the line: manufacturing (DBR) vs. multi-project (CCPM).

**S-DBR Implementation Sequence:**
1. Choke material release (buffer = half current lead time)
2. Put red labels on red orders. Workers know: red orders get whatever they need immediately.
3. Establish BM (manual or software)
4. Set up load control (planned load calculation)
5. Establish safe date rules for Sales to quote
6. Set up POOGI (Process of Ongoing Improvement) — every red order triggers a reason entry

**POOGI (Process of Ongoing Improvement):** Every time an order turns red, a person in production management enters a reason from a prepared list (e.g., "quality problem at work center X," "machine breakdown," "huge queue at work center Y"). Weekly Pareto analysis of reasons drives targeted improvement. This is the formal continuous improvement engine in S-DBR.

**Goldratt's Paradox on Complexity:** The more variables that impact output (complex environment), the simpler the solution must be. An optimal solution in a complex uncertain environment is almost certainly a "sensitive solution" — a tiny deviation from the optimum would cause a large performance drop. In an uncertain environment, you can't stay at the optimum. Therefore: **complexity + uncertainty → simple robust solution** (not detailed optimal scheduling).

---

### Make-to-Stock and Make-to-Availability (MTA)

*(Chapter 10, Eli Schragenheim)*

**The Fundamental Distinction:** In MTO, the customer's firm order dictates quantity AND completion date, directly generating Throughput. In MTS, neither the quantity consumed nor the date of consumption is known at time of production release. The date on a stock replenishment order is artificial. **MTS priority should be based on stock availability, not arbitrary due dates.**

**Why Traditional MTS Fails:**

| MTS Problem | Root Cause |
|-------------|------------|
| Simultaneous stockouts AND excess inventory | Forecast is used as a single number; range of possible outcomes ignored |
| Components "stolen" by overproduction | Mix of MTO and MTS treated identically by MRP |
| Long lead times on urgently needed items | Production queue inflated by stock for forecasted (not real) demand |
| EOQ batch sizes disconnected from reality | Forecast error compounds with batch size decisions |

**The Misunderstanding of Forecasts:** The forecast average (1000 units next month) is useless without the standard deviation (±500 units). Deciding to produce 1000 units ignores that real demand might be 500 or 1500. *Any sound decision must account for the damage of producing too much versus too little.* Neither is captured by the average forecast.

Key forecasting fallacies (Chapter 10):
- **Fallacy of Disaggregation** — Individual location forecasts have much higher variance than aggregate forecasts. Stocking to the average at each location guarantees both excess and shortage simultaneously.
- **Fallacy of the Mean** — Using the mean as the stocking quantity means roughly 50% of the time you're stocked out. Correct requires the standard deviation to target the right service level.
- **Forecasting horizon** — Error grows non-linearly with forecast horizon. Beyond the response time horizon, forecasting is pure guesswork.

**The MTA Solution:** *We commit to our chosen market to hold perfect availability of a group of specific end products at a specific warehouse.*

The commitment is both a marketing message AND an operational discipline.

**Target Level Determination:**
```
Method 1 (Paranoia Factor):
  Target = Average Demand within Replenishment Time × Paranoia Factor
  Paranoia Factor: 1.5 (minimum, no sequence-dependent setups)
                   2.0 (high demand fluctuations and frequent blockages)

Method 2 (Historical Maximum):
  Target = Maximum actual sales within Reliable Replenishment Time
           (over the past 6-12 months)
  
Reliable Replenishment Time = "When you really need it, you can safely get it within that time"
```

**Buffer Status in MTA (Stock Buffer, not Time Buffer):**

Unlike MTO where buffer = time remaining, in MTA the buffer = stock on-hand + WIP in pipeline.

```
Buffer Penetration = (Target Level - Stock Available) / Target Level × 100%

Stock Available = Finished Goods On-Hand + WIP in production pipeline

Green: Penetration < 33%  (more than 2/3 of target in system)
Yellow: Penetration 33-67% (between 1/3 and 2/3 in system)
Red: Penetration > 67%   (less than 1/3 of target in system)
```

**MTA Example (Table 10-1):**

| Item | Quantity | % of Target Downstream | Buffer Status |
|------|----------|------------------------|---------------|
| Finished Goods | 100 | — | — |
| Order 1 (WIP) | 200 | 20% downstream | **Red** (80% penetration) |
| Order 2 (WIP) | 100 | 60% downstream | Yellow |
| Order 3 (WIP) | 100 | 80% downstream | Green |
| **Target Level** | **500** | | |

Order 1 is RED because only 20% of the target is downstream (in warehouse), meaning 80% is missing.

**Daily Replenishment in MTA:**
- Every production order for MTA items is released WITHOUT a due date
- Release triggered by: yesterday's consumption
- Priority set by: buffer penetration color (reddest = highest priority)
- Goal: replenish exactly what was consumed, daily

**Generating Production Orders and Capacity:**
MTA requires *protective capacity* — capacity above and beyond what's needed to meet average demand. Without protective capacity, any demand spike makes replenishment time longer → more items go red → priorities lose effectiveness → stockouts occur.

Red order target: if >20% of replenishment orders are red, the system is losing control. Manage via *planned load* (as in S-DBR) — release orders only up to 80% of replenishment time to keep adequate protective capacity.

**Dynamic Buffer Management (DBM) in MTA:**

The initial target level will be wrong. DBM adjusts it over time:

**Too Much Green (TMG) — Buffer Target Too High:**
- Signal: item spends continuously in green zone
- Cause: demand decreased, supply improved, or initial estimate was too high
- Action: Decrease target level by 33%
- Rule: green check period = twice the replenishment time (conservative — avoid reducing then immediately needing to increase again)
- Cooling period: one replenishment time after reducing before re-evaluating

**Too Much Red (TMR) — Buffer Target Too Low:**
- Signal: after replenishment, item still stays in red zone
- Cause: demand increased, supply deteriorated, or initial estimate too low
- Algorithm: every red penetration is recorded. If sum of penetrations within one replenishment time ≥ size of red zone → increase target by 33%
- Cooling period: one replenishment time after increasing before re-evaluating

**Key DBM Rule (Schragenheim):** Any actual decision to change a buffer should be judged by the human mind. Software recommends; humans decide. Understand *why* the buffer is chronically red/green before acting. A temporary raw material shortage causing a red condition should NOT trigger a target increase.

**Capacity Buffer:** A means to purchase additional capacity quickly (overtime, extra shifts, outsourcing). The *capacity buffer* is *not* extra production capacity kept running — it's the *option* to quickly buy capacity when needed. Keep it in the green most of the time (not fully used). Two triggers for activating capacity buffer:
1. Full planned load substantially higher than normal
2. More red orders than usual

**Which Items Are MTA vs MTO?**

| Item Type | Demand Pattern | Recommendation |
|-----------|----------------|----------------|
| Frequent semi-continuous demand | Coefficient of Variation < 1 (daily sales have low spread) | MTA |
| Sporadic large-quantity demand | Most days zero, occasional large spikes | MTO |
| High-margin, high-demand | Semi-continuous | MTA (prime candidate) |
| Low-margin, sporadic | Sporadic pattern | MTO or eliminate |

Figure 10-2 (semi-continuous sawtooth) = MTA item. Figure 10-3 (sporadic spike pattern) = MTO item.

**Mixed MTA/MTO Environments:** Create separate SKUs for the same physical item (one SKU for MTA, one for MTO). Manage separately. When ~15% of items are MTA in an otherwise MTO environment, reserve 15% of CCR capacity for MTA and base MTO time quotation on 85% of available capacity.

---

---

*See also: [[04-critical-chain-project-management|Critical Chain Project Management]], [[06-distribution-and-supply-chain|Distribution and Supply Chain]]*
