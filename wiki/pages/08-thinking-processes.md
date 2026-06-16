# Thinking Processes (TP)

The Thinking Processes are TOC's most powerful and most underutilized tools. They are a suite of logic-based problem-solving and decision-making methods grounded in *cause-and-effect* reasoning.

Developed by Goldratt between 1989-1992, they answer the three strategic questions:
- **What to change?** (Current Reality Tree)
- **What to change to?** (Evaporating Cloud + Future Reality Tree)
- **How to cause the change?** (Prerequisite Tree + Transition Tree)

### The Foundation: Cause-and-Effect Logic

Everything in TP is built on rigorous cause-and-effect (C&E) logic. The basic building block:

```
IF [Cause] THEN [Effect]
```

Written in logic branches:
```
[Entity A] ──CAUSES──→ [Entity B]
```

Multiple causes use AND logic:
```
[Entity A]  ──┐
               ├── AND ──→ [Entity C]
[Entity B]  ──┘
```

The discipline of making C&E explicit prevents the common management error of addressing symptoms instead of root causes.

### Evaporating Cloud (EC) / Conflict Diagram

The EC is for resolving chronic conflicts — situations where two apparently correct positions seem irreconcilable.

**Structure:**
```
[A: Common Objective]
   ↑                ↑
[B: Need/Condition]  [D: Opposite Condition]
   ↑                ↑
[C: Want/Action]    [D': Conflicting Action]
         ↕ CONFLICT
```

**How to Read:**
- In order to achieve A, we need B. In order to have B, we need C.
- In order to achieve A, we also need D. In order to have D, we need D'.
- C and D' conflict.

**The Insight:** The conflict exists because of hidden assumptions connecting the arrows. Surface and challenge those assumptions. When you find an assumption that isn't universally true, you've found the **Injection** — the paradigm shift that dissolves the conflict rather than merely compromising.

**Example: The Classic Manufacturing Conflict:**
```
[A: Make money]
[B: Maximize throughput] → [C: Run all machines at full utilization]
[D: Reduce operating costs] → [D': Never run machines idle]
CONFLICT: C and D' cannot coexist in a finite-capacity system with variable demand
INJECTION: "Resource utilization ≠ system throughput" — the TOC paradigm shift
```

### Current Reality Tree (CRT)

Maps the current state of a system by connecting *Undesirable Effects (UDEs)* back to their root causes through C&E logic.

```
UDE 1  UDE 2  UDE 3  UDE 4  UDE 5
  ↑      ↑      ↑      ↑      ↑
[Mid-Level Effects]
  ↑         ↑         ↑
[Core Problem — THE root cause of most UDEs]
```

**Process:**
1. List 5-10 UDEs you observe in the system
2. For each pair of UDEs, ask: "Does a common cause exist?"
3. Build upward until you find the core problem that causes most UDEs
4. Validate: if the core problem were solved, would most UDEs disappear?

**Key Gotcha:** UDEs are effects, not causes. The temptation to attack UDEs directly (symptoms) is the reason organizational problems recur. Find the core problem first.

### Future Reality Tree (FRT)

Maps the desired future state after injections are applied. Validates that proposed solutions actually produce desired effects without creating new UDEs.

**Process:**
1. Take your injections (solutions to the core conflict)
2. Build a C&E tree showing how injections lead to desired effects
3. Check for **Negative Branches (NBRs)** — unintended negative consequences
4. If NBRs exist, add **Trimming injections** to prevent them

### Prerequisite Tree (PRT)

Answers: *How do we get from here to there?* Specifically, what obstacles stand between us and the goal, and what intermediate objectives must we achieve to overcome each obstacle?

```
[Goal/Injection]
    ↑
[Intermediate Objective N] ← overcomes → [Obstacle N]
    ↑
[Intermediate Objective N-1] ← overcomes → [Obstacle N-1]
    ↑
[Current State]
```

This is essentially a logic-validated implementation roadmap that deals with reality (obstacles) rather than wishful planning.

### Transition Tree (TT)

The most detailed TP tool. A step-by-step implementation plan where every step is justified by C&E logic. Each action has:
- **Existing reality** (what's true now)
- **Action** (what we do)
- **Expected effect** (what changes as a result)

### Strategy & Tactics Tree (S&T)

The most powerful TP tool. Introduced by Goldratt around 2002, the S&T tree organizes all knowledge needed to transform a company into an *ever-flourishing* organization.

**Structure:**
```
[Top: GOAL — the company's strategic objective]
     ↓
[Level 1: Key Necessary Conditions for the goal]
     ↓
[Level 2: Tactical implementations of Level 1 NCs]
     ↓
[Level 3: Supporting actions for Level 2]
     ↓ ...
```

**The Three Necessary Conditions of Any Strategy:**
1. The solution must provide a decisive competitive edge
2. It must be implementable by people in the organization
3. It must create enough revenue to fund itself

**S&T vs. Other Strategy Frameworks:**

| Framework | What it provides | What it lacks |
|-----------|-----------------|---------------|
| Porter's 5 Forces | Analysis of competitive position | How to change it |
| Ansoff Matrix | Growth direction options | Implementation logic |
| Balanced Scorecard | Multi-dimensional KPIs | Causal logic between KPIs |
| TOC S&T Tree | Full causal logic from goal to daily action | Less emphasis on competitor analysis |

The S&T tree provides implementation plans for five generic business environments:
1. Make-to-Order (Reliable Rapid Response)
2. Make-to-Stock (Make-to-Availability)
3. Projects
4. Consumer Goods Distribution/Retail
5. Pay-per-Click (services)

### TOC TP vs. Other Problem-Solving Methodologies (Chapter 23 — Mabin & Davies)

Understanding why the TP is needed requires knowing what it's *not*. Two major categories of problem-solving methods already exist:

**Hard OR/MS (Operations Research/Management Science)**  
Mathematics-first. LP, simulation, scheduling, data envelopment analysis. Excels at: evaluating trade-offs between well-defined alternatives, optimizing within known constraints. The fatal flaw: OR/MS assumes the problem is already well-defined. As Daellenbach (1994) put it: "The tyro management scientist is often somewhat impatient — 'let's get down to the really interesting mathematical modelling phase. That is real OR/MS!' Unfortunately unless the groundwork is properly done in the formulation, the risk is great that the modelling addresses the wrong problem." You can solve the wrong problem with extraordinary mathematical precision.

**Soft OR / Problem Structuring Methods (PSMs)**  
Designed for "wicked problems" — situations where the problem itself is not yet known. Methods: Soft Systems Methodology (SSM), Cognitive Mapping (CM), Strategic Choice Approach (SCA), etc. These facilitate learning about a problem, represent complexity transparently, develop models interactively, and encourage participation. Strong on Personal and Social dimensions. Weak on Material analysis and action.

**The positioning of TOC TP:**

| Dimension | Hard OR/MS | Soft OR/PSMs | TOC TP |
|-----------|-----------|--------------|--------|
| Defines what the problem IS | Weak | Strong | Strong (CRT) |
| Analyzes root causes | Strong (if problem defined) | Moderate | Strong (CRT) |
| Surfaces conflicting worldviews | Nil | Strong | Strong (EC) |
| Plans action/implementation | Strong (optimization) | Weak | Strong (PRT/TRT/S&T) |
| Checks negative side effects | Nil | Weak | Strong (NBR/FRT) |
| Logic rigor | High (math) | Low | High (CLR protocols) |

TOC covers the entire Mingers-Brocklesby framework: appreciation → analysis → assessment → action, across Personal, Social, and Material dimensions. This is why it functions as a **meta-methodology** — not a replacement for OR/MS or Soft OR, but a system that can orchestrate and complement both.

The key advantage TOC has over Soft OR despite similar positioning: the **Categories of Legitimate Reservation (CLR)** provide strict logic protocols that lend rigor to what would otherwise be qualitative analysis. Every causal link in every tree is subject to formal challenge.

> *"Once you have solved someone's problem, you have forever blocked them from inventing those answers for themselves."* — Goldratt (1990b)

This quote explains why the TP is deliberately participatory: giving people the tools to build their own analysis creates genuine ownership. The solution that emerges from the group's Cloud is not "management's answer imposed on us" but "the answer we found together."

**Why TP remains underused in academia (Chapter 23):**  
Ronen (2005) identified five reasons: heuristic-oriented (academic journals prefer quantitative); cause-effect driven (journals prefer empirical data); originated in practice; perceived as simplistic toolkit; viewed as cult. The irony: the tools that most academic reviewers lack are the ones that would help them solve the problems they're trying to study.

---

### Daily Management with TOC Thinking Processes (Chapter 24 — Oded Cohen)

Most managers think there's a trade-off: time spent on fires (today's crises) vs. time on improvements (tomorrow's performance). This is the wrong frame. The Cloud method makes fire-fighting *productive* — each fire becomes data that reveals a systemic conflict, and the solution to the fire is the direction for the system improvement.

**Three daily-use TP tools:**
1. **Evaporating Cloud (Cloud/EC)** — problem diagnosis and breakthrough solution
2. **Negative Branch Reservation (NBR)** — check solutions for side effects
3. **IO Map** — create implementation plan to deploy the solution

#### The Cloud (Evaporating Cloud) in Practice

The Cloud is TOC in a nutshell. Every unsolvable problem exists because an underlying conflict prevents resolution. The Cloud makes that conflict explicit, surfaces the assumptions that maintain it, and generates an injection that dissolves it.

**Cloud structure — five boxes:**
```
        [B: Need that D satisfies]  ←──  [D: Forced/unwanted action]
       ↗                                          ↕ CONFLICT
[A: Objective]                                    ↕
       ↘                                          ↕
        [C: Need that D' satisfies] ←──  [D': Preferred action]
```

Reading: "In order to achieve A, I need B. In order to have B, I must do D. But I also need C for A. And for C, I must do D'. D and D' are in direct conflict."

**Logical checks (syntax rules):**
- All entities = whole sentences (not phrases)
- Entities do NOT contain causality words (because, in order to, since)
- D and D' = actions in direct conflict
- B and C = positive needs (not negative: "avoid X" → restate as "have Y")
- Diagonals check: D jeopardizes C, D' jeopardizes B

**Five daily applications of the Cloud:**

| Problem Type | Starting Point | Building Sequence | Best Arrow to Break |
|---|---|---|---|
| Inner Dilemma | D/D' (two options you're torn between) | D/D' → C → B → A | C-D' or D-D' |
| Day-to-Day Conflict | D (other side's action), D' (your preferred action) | D/D' → B → C → A | C-D' (your side) |
| Fire-Fighting | B (jeopardized need — the fire) | B → D → C → D' → A | Ideally D-D' |
| UDE Cloud | B (need the UDE jeopardizes) | B → D → C → D' → A | Ideally D-D' |
| Consolidated/Generic Cloud | All boxes generic | A → B-C → D-D' | Ideally D-D' |

**Why break C-D' most often?** The C-D' arrow encodes the procedure, policy, or belief that prevents taking the obviously good action D. Breaking it means finding an injection that achieves need C without requiring D' — i.e., a new approach that satisfies both sides simultaneously.

**The 7-step Cloud process:**

1. **Identify problem type** → select cloud variant
2. **Write a storyline** — factual, objective, like an incident report. Questions: who-what-when-where? What did I want to do? Why? This unleashes the intuition needed to fill the Cloud.
3. **Build the Cloud** — fill D/D', then navigate to C/B, then A
4. **Check the logic** — read each arrow aloud; apply diagonal checks; upgrade wording
5. **Surface assumptions** — for each arrow: "In order to have [tip], I [base], because..." — everything after "because" is an assumption
6. **Construct the injection** — invalidate a significant assumption under B-D, C-D', or D-D'. The injection = "something new that makes the assumption no longer universally true"
7. **Communicate** — prepare for Layers 1-3 of buy-in: agree on the problem (Cloud = agreement tool), agree on the direction (we'll break C-D'), agree on the solution (injection achieves both B and C)

**Building injection check:** "IF [injection] THEN I can achieve B and C without this conflict blocking me because..."

**Inner Dilemma Cloud example (project manager):**
- [D]: See Bill myself (forced)
- [D']: Ignore the whole thing (preferred)
- [B]: Have secured resources (Mary)
- [C]: Bill shows respect for my position as chosen project manager
- [A]: We deliver a successful project
- Injection (breaks C-D'): "I put project needs in front of personal feelings; listen to what Bill has to offer as project manager; negotiate resources with him."

#### Day-to-Day Conflict Cloud

Same 7-step process. Key difference: the conflict involves another person. You write D from *their* perspective (their tactic), D' from your perspective.

**Classic example from *The Goal* — Peach vs. Machinist:**
- [D]: Machinist reset machine to work on missing part for Order 41427 (Peach's demand)
- [D']: Machinist stick to current setting to produce the other urgent part
- [B]: Secure business with important customer (Peach's need)
- [C]: Machinist be acknowledged for contribution to production plan
- [A]: Have a profitable plant now and in the future

The conflict in *The Goal* was not resolved win-win. The machinist was forced to comply. But the Cloud reveals the win-win: break C-D'. If management needs support and willingness from machinist in critical situations, reset the machine AND acknowledge contribution = injection.

**Communication for day-to-day conflict:** Present as A→B→D (validating their view), then A→C→D' (your view), then propose breaking C-D'. Come to the meeting with: "I've been thinking about this and want to find a workable solution. You want D and I want D'. These aren't compatible. I suggest we go with your D but ensure that my C is taken care of. Do you have suggestions?"

#### Fire-Fighting Cloud

The fire reveals a systemic conflict. Managers' fires are caused by three root causes:
1. **Lack of knowledge** — lieutenant doesn't know how to handle the situation
2. **Lack of authority** — lieutenant has responsibility but not authority
3. **Lack of confidence** — fear of being blamed for autonomous action

**Fire-Fighting Cloud building sequence (starts from B, the jeopardized need):**
- [B]: What important need does the fire jeopardize?
- [D]: What action would meet that need?
- [D']: What procedure/policy prevents taking D?
- [C]: What need does that procedure protect?
- [A]: What common objective do both needs serve?

**C-D' assumptions explain why the procedure exists** (usually good reasons — policies don't appear randomly). **D-D' assumptions reveal the rigidity** — the procedure doesn't cover all situations.

**Fire-Fighting solution direction:** Don't throw out the procedure (break C-D'). Find an injection that combines the emergency action AND the procedure into an amended policy that handles the special case. This integrates organizational learning. The "emergency solution" that everyone uses and pretends doesn't exist gets formally incorporated.

#### UDE Cloud — For Systemic Problems and Sales

A UDE is an ongoing complaint that you cannot solve. It's existed for months, attempts to fix it have failed, it has negative impact on performance.

**UDE syntax rules:**
- Present tense (ongoing state, not event)
- Description of state, not action
- Within your area of responsibility
- Something can be done about it
- Not a blame, a speculated cause, or a hidden solution
- One entity, no cause in the verbalization

**UDE Cloud building sequence (Z-shape: B→D→C→D'→A):**

| Box | Question |
|---|---|
| B | Why is this UDE undesirable? What need does it jeopardize? |
| D | What action should be taken to meet need B? |
| C | What other important need prevents always taking action D? |
| D' | What action do you take to meet need C? |
| A | What common objective is achieved with both B and C? |

**System UDE example (Production Manager):**
- UDE: "We have too many shortages of parts for assembly"
- B: Meet production schedules
- D: Not introduce engineering changes in the schedule immediately
- C: Meet customers' requirements for latest designs
- D': Introduce engineering changes immediately
- A: Achieve our business goals
- Injection: Implement DBR (reduces lead time) + CC (speeds engineering) → both needs met simultaneously

**Customer UDE Cloud (Mafia Offer application):**  
When you understand a customer's UDE and build their Cloud, the C-D' assumptions on the supplier side reveal the *industry norms that cause the customer's problem*. Breaking those assumptions with your capabilities = the Mafia Offer.

Example — Retailer with "too many stockouts":
- C-D' assumptions: Supplier views large orders as cheaper; charges premium for urgent deliveries; small orders not economical
- Your injection (if you've implemented MTA): "Buy whatever quantities you need, whenever you need them, at a reasonable price" — breaks all C-D' assumptions simultaneously
- Result: Customer's B (secure revenues from selling what market wants) AND C (control cost per unit) are both achieved. Win-win = Mafia Offer.

#### Consolidated Cloud — Finding the Core Problem

When you have multiple UDEs and want to understand the systemic conflict driving all of them: build 3 UDE Clouds, then consolidate into one Generic Cloud.

**The Three-Cloud Process:**
1. Select 3 UDEs from the area under investigation
2. Build individual UDE Cloud for each
3. Consolidate: for each box (A, B, C, D, D'), write generic statements that capture all three specific statements
4. Check and upgrade the Consolidated Cloud
5. Surface assumptions
6. Construct solution (two tiers: generic injection breaks Consolidated Cloud → provides direction; specific injections break individual Clouds → solve specific UDEs)

**"Flipping" clouds:** When building for group consensus, you may find that Cloud #2 has B and C swapped relative to Clouds #1 and #3. This happens because the same UDE endangers need B for one function (Production) and need C for another (Sales). Before consolidating, flip the swapped Cloud back to the standard orientation.

**Consolidated Cloud vs. Core Conflict Cloud:** The Consolidated Cloud is an approximation. If ≥70% of your UDEs fit the Consolidated Cloud pattern, it can serve as the Core Cloud.

**When to use Consolidated Cloud:**
- Analyzing your area of responsibility (systematic diagnosis)
- Accelerating stalled improvement initiatives
- Buffer Management POOGI: collect top 3 buffer penetration causes, build their Clouds, consolidate → systemic injection

**Production Manager consolidated example:**  
3 UDEs: (1) insufficient capacity, (2) priorities change too frequently, (3) too many engineering changes  
Generic Cloud result:
- B: Production meets department performance measurements (on time, within budget)
- C: Sales/Engineering provides flexible, fast, reliable service with latest designs
- D: Not accommodate all customer demands for schedule changes and new product introduction
- D': Accommodate all customer demands for schedule changes and new product introduction
- A: Achieve our business objectives

This Generic Cloud reveals that the conflict is Production's measurement system (local) vs. the company's need for responsiveness (global) — a classic local-vs-global conflict.

#### The U-Shape — TOC's Problem-Solving Architecture

The U-Shape is the visual that integrates all TP tools into a coherent methodology. It answers: what does the complete TOC problem-solving process look like from diagnosis to implementation?

```
Left Side (Current Reality)       Pivot (TOC)       Right Side (Future Reality)
─────────────────────────────────────────────────────────────────────────────
Low Performance Measures           TOC Direction     High Performance Measures
        ↓                          of Solution
   UDE  UDE  UDE                      ↑               DE   DE   DE
      UDE  UDE              ────→  Injections  ←────   DE   DE
           ↓                                           DE  ←── NBRs
      D  D' (conflict)                                 ↑
         B   C                                    TOC Injections
              ↓
             A (Cloud)
```

**Three basic assumptions of TOC embedded in the U-Shape:**
1. **Convergence** (left side): Reality and human systems are governed by cause-and-effect relationships. It is always possible to find a root cause. Most UDEs trace to one core problem.
2. **No conflict between local and global** (right side): Conflicts are caused by perceptions or flawed systems — not by the universe. There must be a win-win solution for every conflict. The injections on the right side of the U-Shape ARE the win-win solution.
3. **Respect** (entire U-Shape): Handle people with respect. The U-Shape represents this assumption because it takes seriously the concerns of all parties, represents all views logically, and creates solutions that serve everyone's genuine needs.

The U-Shape is used for individual problems AND for full enterprise transformation — the same structure scales from "my afternoon project manager conflict" to "our company's five-year strategic transformation."

#### Strengthening Solutions — The NBR (Negative Branch Reservation)

After building your Cloud solution (injection), before deploying it, check for negative side effects. This corresponds to Layer 4 of buy-in: "Yes, but it will have negative ramifications."

**The distinction between Obstacles and NBRs:**
- **Obstacles** appear *during the transition* — they block implementation. Handled with IO Map (PRT).
- **NBRs** appear *after implementation is complete* — they are ongoing side effects of the solution being in place. Handled with NBR process.

**7-step NBR process:**
1. Write injection at bottom + perceived negative outcome at top as IF→THEN
2. Surface logical arguments: "IF [injection] THEN [negative outcome] BECAUSE..." — chain of entities
3. Place entities that WILL happen (from the injection) in the backbone (spine)
4. Place entities that CURRENTLY EXIST as side conditions (supporting assumptions)
5. Check where the backbone turns negative — this is the point where intervention is needed
6. Develop a supporting injection that trims the negative branch at that point
7. Check: does the supporting injection eliminate the negative outcome?

**Example (Fire-fighting amendment):**
- Injection: "Whenever shipment at risk from missing delivery info AND Customer Account Manager unavailable, Shipping Clerk may contact customer"
- Perceived negative: "Customer will perceive Account Manager as irresponsible and unprofessional"
- Backbone: [Injection] → [Shipping Clerk tells customer they don't have delivery info] → [Customer thinks Account Manager didn't pass on information] → [Negative]
- Supporting injection: "Shipping Clerk tells customer: 'In order to provide the quickest, best service possible, we would like to re-check the delivery information'"
- This reframes the call as service excellence, not incompetence → negative branch trimmed

#### The IO Map — Implementation Plans

After NBR validation, deploy with an IO Map. The IO Map is the implementation sequence that answers: "How do we cause the change?"

**Two inputs to the IO Map:**
- **Necessary deliverables**: tangible achievements that must happen for the injection to become reality (IOs that you know how to achieve)
- **Major obstacles (show stoppers)**: things that could completely block implementation — you know they're obstacles but don't yet know how to overcome them

**7-step IO Map process:**
1. Write the injection clearly
2. Record all perceived obstacles (format: "we do not have..." or "we do not know...")
3. Identify show stoppers (obstacles you don't know how to overcome) — mark with X
4. For obstacles you CAN overcome: write the tangible IO that overcomes the obstacle
5. For show stoppers: identify the blocking factor → develop IO to overcome the blocking factor
6. Group IOs by topic/function
7. Sequence IOs into a dependency map (IO A before IO B if B requires A's output)

**Result:** The IO Map = implementation roadmap where every step is justified by necessity logic, obstacles are named and addressed, and the sequence respects real dependencies. This is the lightweight field version of the full Prerequisite Tree.

**Communication layers covered by the full U-Shape + NBR + IO Map:**
- Layer 1 (agree on problem): the UDE and the Cloud
- Layer 2 (agree on direction): breaking C-D'
- Layer 3 (agree on solution): the injection + why it achieves both B and C
- Layer 4 (no negative ramifications): NBR analysis + trimming injection
- Layer 5 (can be implemented): IO Map addresses all obstacles

---

### The Full TP Toolkit in Depth (Chapter 25 — Lisa Scheinkopf)

Chapter 24 gives you the daily tools. Chapter 25 gives you the complete integrated system — all seven TP tools, their logical foundations, their construction rules, and how they fit together into the S&T Tree.

#### The Foundational Premise: Inherent Simplicity

Goldratt's most important epistemological claim: *"The key for thinking like a true scientist is the acceptance that any real life situation, no matter how complex it initially looks, is actually, once understood, embarrassingly simple."* — (*The Choice*, 2009, p. 9)

This is not optimism. It is Newton's Rules of Reasoning in Philosophy (1729): nature is simple and consonant with itself; few causes are responsible for many effects. TOC builds its entire framework on the belief that every system's persistent problems are caused by a very small number of root conflicts — and that finding them is within anyone's reach, without a PhD and without genius. What's required is: *the courage to face inconsistencies and not run away from them.*

**Five TOC Premises** (derived from inherent simplicity + definition of conflict, Fig. 25-7):

1. Nature is simple and always consonant (harmonious) to itself
2. **People are good** — humans are naturally harmonious; conflicts are not natural states
3. **People have the innate ability to think logically**
4. **Every conflict can be removed** — conflicts are man-made, not natural
5. **There is always a win-win solution**

These aren't religious beliefs — they are possibilities. You don't have to believe them as facts. Just agree they might be true, and work from that possibility. The TP tools will then be enormously productive. Approach them skeptically and you will find every conclusion suspect and every disagreement proof that TOC "doesn't work."

#### Basic Building Blocks

Everything in the TP rests on two mapping primitives:

**Entity**: a description of an element of a situation, stated as a simple, complete sentence. Entities can be causes, effects, or both. They exist independently; an entity is not a statement of cause-effect (that's what the arrow does).

**Arrow**: represents "because." The entity at the pointed end is the effect; the entity at the non-pointed end is the cause. Every arrow is a hypothesis.

**And Connector (banana)**: an ellipse or straight line across multiple incoming arrows, meaning all sources are *jointly* necessary to produce the effect. Neither source alone is sufficient.

**Two types of logic:**

| Logic Type | Reads as | Tools that use it |
|------------|----------|-------------------|
| **Sufficiency** | "If X, then Y" / "Y exists because X exists" | CRT, FRT, NBR, TRT |
| **Necessity** | "In order to have Y, we must have X" / "Y is impossible without X" | EC, PRT, S&T |

The difference matters: sufficiency says X alone causes Y. Necessity says X is one of possibly many conditions required for Y — but if X is absent, Y is impossible regardless of everything else.

#### Categories of Legitimate Reservation (CLR) — The Rules for Checking Logic

Goldratt developed the CLR to enable rigorous checking of any cause-and-effect diagram. Three levels, seven categories:

**Level 1 — Clarity**: "I don't understand entity 10, the causal relationship, or this segment of the diagram. Please clarify." Always the first challenge. Ensures shared understanding before scrutinizing logic.

**Level 2 — Entity Existence and Causality Existence**:
- *Entity Existence*: "I don't believe entity X actually exists in this situation." Challenge the facts.
- *Causality Existence*: "I don't believe X actually causes Y in this situation." Even if both exist, the causal arrow might be wrong.

**Level 3 — Additional Cause, Cause Insufficiency, House on Fire, Predicted Effect Existence**:
- *Additional Cause*: "There's at least one other cause as significant as the one you've shown." (Magnitudinal and — you've captured part of reality but not all of it)
- *Cause Insufficiency*: "X alone is not sufficient to cause Y — something else must also be present." (Conceptual and — requires banana connector)
- *House on Fire*: "You've reversed cause and effect — you know the effect exists, but that's how you know the cause, not why the cause exists." Smoke billowing = how you know the house is on fire, not the reason it's on fire.
- *Predicted Effect Existence*: "If X truly causes Y, then X should also cause Z (a predicted side effect). Z doesn't exist, so X is not the real cause of Y." The killer reservation — kills false causalities with a counter-prediction.

> **Practical rule**: In the vast majority of cases when Goldratt asked ~40 intelligent adults to write "because" sentences, they came to realize their original statements were *wrong* once they applied just these checks. Most decisions we make every day are based on unchecked cause-effect assumptions.

#### Three Questions of Change

Every meaningful improvement requires answering three questions (Goldratt, 1990):

```
1. What to Change?        → CRT identifies the core problem
2. To What to Change?     → EC identifies the conflict + FRT designs the solution
3. How to Cause the Change? → PRT finds obstacles, TRT plans actions, S&T synchronizes everything
```

The TP tools map to these three questions exactly (Table 25-3):

| Thinking Process | What to Change? | To What to Change? | How to Cause the Change? |
|------------------|-----------------|--------------------|--------------------------|
| Current Reality Tree | Core Problem | | |
| Evaporating Cloud | Core Conflict | Breakthrough Injection | |
| Future Reality Tree | | Solution | |
| Negative Branch | | (modifies solution) | |
| Prerequisite Tree | | | Intermediate Objectives |
| Transition Tree | | | Actions |
| **Strategy & Tactic Tree** | **Communication and Synchronization across all** | | |

A key term: **choopchick** (Yiddish: triviality elevated to importance). TOC warns explicitly against implementing solutions for non-problems — spending energy justifying an idea rather than validating it. The three questions of change are the antidote: internally honest, scientific, logical. Build the CRT first before you fall in love with a solution.

#### Current Reality Tree (CRT): What to Change?

The CRT is a cause-effect model of the existing situation. Its purpose is to identify the *core problem* — the one cause responsible for most UDEs in the system.

**Two construction methods:**

**Method 1: Snowflake Method** (traditional)
1. Pick a subject matter — you must care enough to implement AND have direct experience with it
2. Identify 6-12 UDEs (Undesirable Effects) — entities that describe aspects of the situation you want to improve. Not causes, just observed undesirable realities.
3. Use intuition to connect UDEs via cause-effect; validate entities, causality, and clarity as you build
4. Add entities to tell the complete story; some initial UDEs may turn out to be caused by other UDEs
5. Find the core — the entity that is a cause only (no arrows pointing to it) responsible for 70%+ of UDEs
6. Construct EC from the core problem to crystallize the conflict

**Method 2: Three-Cloud Method** (easier to learn)
1. List 6-12 UDEs
2. Select 3 UDEs from diverse system aspects (not causally connected to each other)
3. Create a UDE Cloud from each (Step 1 in Fig. 25-24: 1=UDE, 2=D'=opposite of UDE, 3=B=rule forcing the UDE, 4=C=need jeopardized by UDE, 5=A=objective requiring both B and C)
4. Synthesize a Generic Cloud by finding the common A, B, C, D, D' pattern across all three clouds (Table 25-4)
5. The Generic Cloud IS the core conflict → build the CRT backward from it

**Bank case study** (from Cox, Blackstone & Schleier, 2003):
- 13 UDEs including: bank tellers constantly quit; tellers don't know loyal customers; bank loses revenue; poor customer service complaints
- Core problem (entity 140): "The bank is unable to maintain an adequate pay structure to provide stable employment"
- Bank Cloud (Snowflake): A=stable workforce, B=attract good entry workers, C=retain good workers, D=raise entry pay levels, D'=raise current employee pay levels
- Bank Generic Cloud (Three-Cloud): A=healthy profitable bank, B=minimize costs, C=maximize revenues, D=sacrifice service quality, D'=don't sacrifice service quality
- **Key assumption broken**: "The bank's budget for hiring, training, and raises couldn't be increased" → FALSE: branch manager had authority over *total budget* (not the raise allocation). Shifting money from hiring/training to salaries would simultaneously allow paying new hires more AND reduce turnover-driven hiring costs.

#### Evaporating Cloud (EC) in Depth

The EC is always the bridge from current reality to future reality — it names the conflict, finds the erroneous assumption, and generates the injection direction.

**Construction process** (steel products POOGI example):
1. Write D and D' — mutually exclusive actions. Test: "If D exists, then C cannot. If D' exists, then B cannot."
2. Identify B (what need requires D?) and C (what need requires D'?)
3. Surface assumptions for every arrow: A→B because ___, A→C because ___, B→D because ___, C→D' because ___, D≠D' because ___
4. Find the invalid assumption — the one that, when challenged, generates an injection that makes D and D' coexist
5. Formulate injections: "If [injection], then [A can be achieved without B or C or D or D']"

**Steel products example** (Table 25-2):
- D: Allow green orders to wait for assigned quench tanks
- D': Don't allow green orders to wait — move to any equivalent resource
- Invalid assumption for B→D: "No other resources are capable of doing the job at like cost and quality" → TEAM REALIZED THIS WAS INVALID (equivalent tanks existed at nearby plants)
- Invalid assumption for D≠D': "Routings specify a specific location" → HELPED TEAM FORMULATE SOLUTION
- Injection: "If the resource on the routing is busy and an equivalent resource is available, move orders to any equivalent resource — irrespective of color (priority)"
- Implementation: modify routings as new orders are placed; MTO company → modify only when needed

#### Future Reality Tree (FRT) and Negative Branch Reservation (NBR)

**FRT**: cause-effect model of the *desired future state*, showing how injections (from the EC) lead to desired effects (elimination of UDEs) and achievement of the Cloud's objective.

**NBR**: maps how an injection could lead to *undesirable side effects*, then modifies the injection to prevent them.

**Construction steps** (Table 25-5):

| Step | FRT | NBR |
|------|-----|-----|
| 1 | Write initial injection | Write injection as entity |
| 2 | List intended benefits (DEs) | List predicted UDEs (cons) |
| 3 | Connect injection → benefits | Connect injection → predicted UDEs |
| 4 | Validate causality; reinforce with positive loops | Validate causality |
| 5 | Check for NBRs | Trim the negative branch: find where transition from neutral→negative occurs; add injection there |

**Bank FRT result** (Fig. 25-30): The injection "bank uses hiring/training money to raise entry pay" cascades through 10+ effects including: better entry hires → lower turnover → less constant training → reduced hiring/training costs → budget freed for raises → further loyalty → bank grows → more budget. Employee turnover "dropped like a stone," customer service improved, bank grew. A decade later: tellers and managers greeted customers by name. (*The fish stinks from the head.* — Yiddish proverb. When the bank was acquired, new management reimposed old policies. Turnover returned to original levels.)

**NBR example** (DBR implementation): Injection = "Company manages operations per four concepts of flow" → Workers appear idle → Management and co-workers are critical of idle workers → Workers slow down to avoid criticism → Revealed capacity becomes hidden. Injection modification: educate all management and co-workers that idle non-bottleneck workers indicate correctly functioning DBR system.

#### Prerequisite Tree (PRT): Mapping Obstacles to IOs

The PRT builds the *logical roadmap* from current state to injection achievement. It uses necessity logic (same as the EC) but inverted: instead of starting from entity boxes and surfacing assumptions, you start with the *obstacles* (aspects of current reality that block the injection) and define IOs (entities that, once achieved, cause the obstacle to no longer be an obstacle).

**3 construction steps:**
1. For each injection, list major obstacles: entities that exist in current reality and, *because* they exist, prevent the injection from becoming reality
2. For each obstacle, define an IO — an entity that, once implemented, causes the obstacle to be overcome (by eliminating it OR by finding a path around it so it no longer matters)
3. Sequence IOs using necessity logic: "Before we can have [later IO], we must have completed [earlier IO]"

**Construction tips:**
- Start with the most ominous injection (hardest to achieve) — you'll address the easier ones along the way
- Verify each obstacle really exists in current reality (not an imagined obstacle)
- Verify IO causality: will the IO actually overcome the obstacle?
- Identify necessary condition relationships *between* IOs from different injections — this integrates the implementation plan

**Bank PRT** (for "Personnel develops a competitive pay package"):

| Obstacle | IO |
|----------|-----|
| Bank doesn't know local wage rate structure | Contact Chamber of Commerce for salary surveys |
| Bank doesn't know what other banks pay experienced help | Check with local banking association for experienced pay levels |
| Management lacks clear definition of "competitive" | Management reviews data and sets pay 10% above comparable work |
| No clear policy for removing marginal employees | Establish performance guidelines + feedback; terminate marginal employees |

> **Note**: When an S&T is used, it typically replaces the PRT for complex, multi-stakeholder implementations. The S&T handles obstacles at its lowest level of detail.

#### Transition Tree (TRT): Choreographing Actions

The TRT is the most detailed TP tool — it sequences the actual *actions* to take, not just the objectives to achieve. Use the TRT only when an injection or IO requires meticulous planning because the actions are risky, complex, or require precise sequencing (sales meetings, supplier negotiations, buy-in sessions). 

**Key insight**: "Never mistake motion for action." — Hemingway. The TRT distinguishes between an action (which serves a need and changes conditions) and mere motion (which doesn't change the system's state).

**TRT structure** (each action has a 3-entity cluster):
- **Need** (bottom): why the action must be taken at all
- **Appropriate condition** (middle): the condition that must be in place before you take the action — "I have the ability to take it AND it won't lead to serious negative effects"
- **Working assumption**: why the action satisfies the need; what you assume when claiming the action is the right one
- **Action**: the specific thing you will do when the appropriate conditions exist

**Construction steps:**
1. Identify objective; write it as entity
2. Write all actions in expected sequence; build the "spine" (first action at bottom, objective at top)
3. For each action, verbalize the cluster (appropriate conditions, need, working assumption)
4. Check causality: are need + appropriate conditions + working assumption *sufficient* to justify the action?
5. Check for negative branches; modify actions

**When TRT is used**: For retail selling example (S&T step 5.123.2), the TRT designs the exact choreography of a "Raising Interest Meeting" — how to get a procurement manager to agree that delivery delays are a real problem before you introduce your reliability offer. The sequence is critical because presenting the offer too early triggers "too good to be true" skepticism; each action creates the appropriate condition for the next.

---

### The Strategy & Tactic Tree (S&T Tree): The Integration Layer

The S&T is the most important addition to the TP since the original six tools. It is not just a planning document — it is the *synchronization mechanism* for any major organizational initiative.

**The problem it solves**: When an organization undertakes a Viable Vision implementation or any major change, dozens of people at different levels and functions need to make changes. If they don't understand the *why* behind their specific changes, they will:
- Make their own assumptions about what's important
- Conflict with adjacent functions
- Revert to old behavior under pressure
- Implement the "what" without the "why" and get partial results

The S&T answers four questions for *every person in the organization* at whatever level of detail they need:
1. For each change I need to make, why do I need to make it? (→ Necessary Assumption)
2. What will the change achieve, vis-à-vis the goal of the initiative? (→ Strategy)
3. What do I actually need to do to make the change? (→ Tactic)
4. Why will the actions achieve the needed change? (→ Parallel Assumptions)

#### S&T Anatomy

**Step 1 (The Goal)**: Always states the goal of the initiative. For Viable Vision:
> "The company is an Ever Flourishing Company; continuously and significantly increasing value to stakeholders — employees, clients and shareholders."

From Step 2 downward, every step has five elements:

| Element | The "What" or "Why" | Definition |
|---------|---------------------|------------|
| **Necessary Assumption** | Why of the Step | The reason the higher-level strategy can't be achieved without a change. Describes the *need* for this step to exist at all. |
| **Strategy** | What of the Step | The objective — the intended outcome. When strategy is achieved, the need described by the Necessary Assumption is met. |
| **Parallel Assumptions** | Why of the Tactic | Conditions that exist in reality leading to a specific course of action; explain *why the tactic achieves the strategy.* These are checkable facts — if they're wrong, the tactic must change. |
| **Tactic** | How of the Step | What needs to be done to achieve the strategy. In a well-written S&T step, the tactic is *obvious* once the parallel assumptions are read. |
| **Sufficiency Assumption** | Why of the Next Level | Explains the risk that will prevent the tactic from being implemented correctly if not addressed. Triggers the *next layer of detail.* |

**Viable Vision Step 1** (Table 25-7):
- Strategy: Ever Flourishing Company (increasing value to stakeholders)
- Parallel Assumptions: Realizing a VV turns a company into an Ever Flourishing Company; T must grow faster than OE; exhausting resources/taking high risks severely endangers VV
- Tactic: Build a decisive competitive edge and the capabilities to capitalize on it, on big enough markets without exhausting resources
- Sufficiency Assumption: The constraint is management attention. The company must operate based on robust procedures, otherwise the constraint is wasted.

#### Cascading Levels of Detail

Each step details the step above it. The S&T cascades from:

```
Level 1: Goal
Level 2: Major components (e.g., Build DCE, Capitalize on DCE)
Level 3: Functional areas (e.g., Building DCE → Operations + Sales)
Level 4: Specific changes (e.g., Defining target market, Sales execution)
Level 5: Concrete actions (e.g., Mastering the core, Closing deals, Turning customers into clients, Sales process POOGI)
```

(Fig. 25-35 shows a full 5-level tree for a Viable VIsion S&T)

**When to add a layer**: Only when there's a real chance that *inertia* — the tendency to think the same way you've always thought — will prevent the right actions. If people will naturally do the right thing from the tactic at Level N, Level N+1 is unnecessary. The Sufficiency Assumption is the verbalization of this risk.

**Logical relationships between levels** (Fig. 25-36):
- Steps at Level N are *each necessary* (necessity logic) for the Strategy of the Level N-1 parent step
- Once ALL Level N steps are implemented, the Level N-1 Strategy is achieved
- The tactic causes the strategy (sufficiency logic — cause and effect)
- Parallel assumptions explain WHY the tactic achieves the strategy (they're the intermediate causal entities)

#### S&T and the Standard TP Tools: The Cross-Reference

Every element in an S&T has a home in the TP analysis that preceded the S&T (Table 25-9):

| TP Tool | Necessary Assumption | Strategy | Parallel Assumptions | Tactic | Sufficiency Assumption |
|---------|---------------------|----------|---------------------|--------|----------------------|
| CRT | UDEs | | Entities + causalities in current reality | | Causalities |
| Evaporating Cloud | Conflict (D-D') | A, B, C entities + Injections | | Injections | Assumptions |
| FRT | | Summary of DEs + Injections | Entities + causalities in current reality | Injections | |
| NBR | | Injections | Entities + causalities in current reality | Injections | |
| PRT (replaced by S&T) | Obstacles | IOs | | IOs | |
| TRT (replaced by S&T) | Need entities | | Working assumptions | Actions | |

When building an S&T, you typically don't need to build complete PRTs or TRTs separately. The S&T incorporates their logical content at the appropriate levels of detail.

#### Implementing an S&T: One Step at a Time

The single most important rule: **implement one S&T step at a time, from left to right.**

Why this rule matters:
1. **Verification**: Once you implement the tactic, you should observe the strategy coming into existence. If the strategy doesn't appear, three things might be wrong: tactic not implemented correctly; some other reality blocking the strategy; parallel assumption was incorrect. Implementing one step at a time means you know immediately which step is causing a discrepancy.
2. **Exponential complexity reduction**: Each additional simultaneous step multiplies the variables to check. One at a time = fast diagnosis; many simultaneously = analysis paralysis.
3. **Conviction building**: People who experience the tactic→strategy cause-effect firsthand are increasingly blocked from going back to the old way. Experience creates conviction that the S&T is correct.
4. **Bad multitasking prevention**: Taking on multiple S&T steps simultaneously always extends timelines and increases errors.

**NBR use during S&T implementation**: Before beginning a Viable Vision implementation, management teams run multi-day NBR sessions to surface reservations about specific S&T tactics. Each NBR either modifies the S&T (if the concern is valid) or resolves the concern (if the concern was based on a misunderstanding). Eighteen NBRs in one documented session — most resolved by better understanding of the S&T, two led to S&T modifications.

**TRT use during S&T implementation**: For high-stakes tactics (e.g., the "core meeting" with a potential customer using the reliability offer as a Mafia Offer), the TRT choreographs the exact sequence: first validate the damage of delays as a real problem the client cares about, then present the criteria for judging solutions, then reveal your offer against those criteria. Reversing this sequence triggers the "too good to be true" objection.

#### The S&T as Knowledge Organizer

The S&T is the single document that:
- Organizes answers to all three questions of change in one place
- Provides cascading levels of detail matched to each person's role and function
- Makes every assumption explicit (checkable, not hidden)
- Creates alignment *vertically* (each level serves the level above) and *horizontally* (synchronization across functions)
- Enables ongoing validation: if an assumption is violated during implementation, the S&T shows exactly which steps need to be reconsidered

Grinnell's Project Leadership Model (2007) shows why most initiatives fail despite good ideas (Fig. 25-39):

```
Goal Achievement
      ↑
Actions: Coordination & Execution
      ↑
Decisions: Deciding, Planning, Scheduling
      ↑
[Information Flow] ← THE PINCH POINT
      ↑
Relationships, Politics
      ↑
Individual Behavior: Actions, Perceptions, Feelings
      ↑
Mindsets: Beliefs, Culture
```

Most TOC implementation focuses on actions and decisions (above the pinch point). But the actual leverage is below — in mindsets, individual behavior, and relationships. The TP changes the stuff below the information line. The S&T makes the information visible and clear. Together they address the full system.

---

### TOC for Education (TOCfE) — Chapter 26

The TP isn't just for factories and companies. In 1995, Goldratt founded TOC for Education (TOCfE) as a not-for-profit to disseminate the logic tools to children. By 2010: 200,000+ adult education stakeholders trained, 8M+ children in 21 countries (Brazil, Colombia, Costa Rica, Ecuador, Israel, South Korea, Malaysia, Philippines, Poland, Russia, Serbia, Singapore, Republic of South Africa, Taiwan, Trinidad & Tobago, UK, US, Venezuela).

#### The Core Conflict in Education (Fig. 26-1)

```
       B: Prepare all children to be productive and responsible
      ↗                                          ↖
A: Educate well                           D: Meet learning and behavior needs
      ↘                                          ↗          of ALL students
       C: Work effectively within              vs.
         existing resource limitations   D': Prioritize or set criteria for meeting needs
```

Educators face an impossible squeeze: unlimited stakeholder expectations (academic skills AND life skills AND behavior AND career readiness) constrained by severely limited time. The system forces prioritization — which means some students' needs are sacrificed. Every reform program adds requirements without removing others. The core conflict is structural, not a failure of educators.

**Invalid assumption broken**: You don't have to choose between academic content and life/thinking skills. If thinking and communication tools *are* the curriculum delivery mechanism, you get both simultaneously — and students develop the ability to take responsibility for their own learning, removing pressure from teachers.

#### Three TOCfE Tools

TOCfE simplifies the TP to three tools with child-friendly names and graphic organizers (Fig. 26-2):

| TOCfE Tool | TP Equivalent | Core Function |
|------------|---------------|---------------|
| **The Cloud** | EC (Evaporating Cloud) | Define and resolve conflicts; surface assumptions; develop empathy for other perspectives |
| **The Logic Branch** | Cause-effect tree (NBR/CRT) | Organize and explain information; identify consequences of actions; build causal reasoning |
| **Ambitious Target Tree (ATT)** | PRT (Prerequisite Tree) | Set ambitious goals; identify obstacles; develop intermediate objectives; take ownership |

**The Cloud in education**: The Cloud teaches students that *the situation is the problem, not the people.* When Joel called Alex names on a Singapore playground, Vice Principal Wong Siew Shan used the Cloud rather than punishment. Joel's need: have fun. Alex's need: be respected. Conflict: Joel calls names / Alex doesn't want to be called names. Surfacing assumptions revealed Joel only thought calling names was a way to have fun. Joel came up with his own injections. Result: "After writing that his need was to have fun and, in order to do so, Joel wanted to call Alex names, Joel looked at me sheepishly and said that it wasn't really true."

Age range for Cloud application: 4 years old through adult. At 4, they name the wants/needs/goal with help. By age 7 (Oliver Twist example at Nottingham nursery school), children independently write the Cloud to analyze fictional characters' dilemmas.

**Cloud for bullying** (University of Michigan high school, Doug Roby, 1999): Group intervention with ~20 senior girls involved in hazing. Thirty-minute Cloud session. Students revealed that their need for "authority/power" and "safety/prepared for my future" were both jeopardized by hazing — because hazing jeopardized *their own* safety. "Students grew in self-awareness; they no longer felt a need to harass others." Detentions/suspensions previously the only response; TOC Peer Mediation eliminated the root cause.

**Cloud across 21 countries**: Colombia, 2005 — 15-year-old Ana Maria Conde's AGOAL Academy team used TOCfE peer mediation, competed among 180 projects submitted to the Universidad Nacional and the Mayor of Bogota, won first place, resulting in the University sponsoring training of 10,000 students and 100 peer mediators.

**The Logic Branch in education**: Cause-effect trees for students. Two applications:
1. *Academic content*: Connect facts via cause-effect instead of memorizing them in isolation. 5th grade water pollution Logic Branch (Gila Glatter, Israel): students constructed a full cause-effect map of water pollution consequences, making the science memorable through logical connections. Two students in the same family (ages 6 and 9) both participated meaningfully in the same Paul Revere's Ride lesson — 6-year-old listed events in sequence, 9-year-old added supporting details and inferences using the same structure.
2. *Behavior self-regulation*: Students write the "negative branch" of their own behavior choices. Belinda Small, 7th grade Florida teacher: before TOC, the disruptive student was *sent* to the office 40 times in 6 weeks. After one Logic Branch session where the student wrote (in his own words) the chain of his actions' consequences, he completed the rest of the school year without a single repeat offense with that teacher. Holly Hoover: "Of all my students who completed their negative branches on being tardy to class, none have been late again. 100% success!"
3. *Scale*: Malaysia Ministry of Education Transition Program (2000) — Khaw Choon Ean engineered training for 30,000 first-grade teachers in 8,000 primary schools within 3 months. Logic Branch painted as *hopscotch* on playgrounds — kinesthetic cause-effect learning for children who cannot yet read.

**The Ambitious Target Tree in education**: Students first state an ambitious target (goal), then identify obstacles (what's blocking them), then develop intermediate objectives (how to overcome obstacles). Key pedagogical insight: when students write their obstacles, they *blame others* (grumpy teachers, lazy classmates). When they are asked to write IOs — what they personally could do — they *take ownership*. Teachers at Maria E. Villarreal Primary School (Mexico): "I can see they are growing up because they are using the TOC tools to think through their problems."

**TOCfE summary**: The three tools aren't dumbed-down versions of adult tools. They're the same logical structures, stripped of business jargon, presented with visual scaffolding. They develop the fundamental life skills of thinking clearly, communicating logically, resolving conflicts, and taking responsibility — which transfer across every subject, every culture, and every age group. The student who can build a Logic Branch for Paul Revere's Ride can build a CRT for their factory 20 years later.

### TOCfE: Research Validation and Global Scale (Chapter 26 Conclusion)

**Ambitious Target Tree in action:**
- *Raising Reading Test Scores* (Belinda Small, 7th grade Michigan): The key unexpected finding — when students listed obstacles, most related to test-taking confidence and multiple-choice strategy, not content knowledge. ATT empowered students to develop their own strategies: use a pencil to divide passages into smaller sections; have reminders in the margins; underline key differences between answer choices. Total time: ~30 minutes on Day 1 + ~30 minutes on Day 2. "The tool enabled the STUDENTS to: think of the solutions, create the language, use THEIR logic, form the connections between the State Academic Standards and the FCAT test questions."
- *DECS Philippines "BRIGHT MINDS READ"*: Dr. Cora Santiago supervised 17 school superintendents covering 8 million children. Used ATT to write a "ZERO NON-READER" proposal → accepted as scholar by the Asian Institute of Management → McDonalds adopted as CSR project → became a flagship national reading program.

**Specialized applications** (beyond mainstream classrooms): Romani children in caravans (Netherlands, Fiet Muris); children and adults with dyslexia, Asperger syndrome, Down syndrome, cerebral palsy; gifted children; at-risk/dropout prevention; asocial behavior disorders. The TOC tools require no minimum education level — only the ability to think logically, which is universal.

**Research validation:**
- Edyta Sinacka-Kubik (2006-2007, University of Gdansk, Poland): 18-month program, 22 children (experimental group, TOCfE) vs 22 children (control group), both in sociotherapeutic centers. Statistically significant: TOCfE group showed lower Antisocial Behavior scale scores, lower Withdrawal scale scores, higher Socialization scale scores, higher Motivation to Learning scale scores. "On the grounds of these optimistic results, visible even in a small group, we can think that in much bigger groups, the effect would be more significant."
- Dr. Jenilyn Corpuz (Philippines, 2005): New Era High School — TOCfE tools as intervention instruments in technology and livelihood education improved self-efficacy in communication and behavioral skills.

**Materials ecosystem:**
- **TACT** (Thinking And Communication Tools) seminar workbooks: Spanish, Dutch, Hebrew, Russian, Portuguese, Serbian, Polish, English — primarily behavioral applications
- **Thinking Across the Curriculum** (Suerken, 2009): teaches tools through curriculum applications with standard professional development criteria and measurable learning objectives
- **Gila Glatter Hebrew workbooks**: *Solving Every Day Conflicts* (ages 5-8, 8-12, 10-15), *The Way of Achieving a Target* (ages 8-12, 10-15), *Think Before You Act* (ages 5-8, 8-12)
- **Animated story**: "The Story of Yani's Goal" (CD + book format) — teaches the Cloud through narrative; moral: you can achieve goals if you think your problems through to win-win solutions

**The ongoing improvement spiral:** TOCfE has experienced exactly what Whitman described: "From every fruition of success, no matter what, shall come forth something to make a greater struggle necessary." Rising expectations, more work, ever-changing realities. The three questions of change are not one-time fixes but applied cyclically as new obstacles emerge.

> "TOCfE will enable more and more children around the world not only to become responsible and productive adults, but also to engage in ever-flourishing life-long learning that, like success, is not a destination but a journey." — Kathy Suerken

---

### TOC in Prisons (Chapter 27 — Christina Cheng)

**Context:** Singapore, August–December 2006. National Trade Union Congress (NTUC) + Rehabilitative Division of Singapore Prison Services engaged TOC Asia Pte Ltd. Goal: prepare pre-release adult inmates to *sustain* employment post-release. 18-hour workshop over 2 weeks. Success metric: job retention for first 3 months of employment. Historical baseline: **20%**. Pilot result: **59%** — threefold increase.

Demographics: 60 male adults, age 21-60; Malay (50%), Chinese (42%); primary school education or below (46%). Maximum variation: a Malay-speaking elderly inmate, slightly deaf and illiterate, could be seated next to an English-educated postgraduate sociologist.

#### What to Change

PRT focus groups (officers and inmates interviewed separately) with ambitious target "To be successful in the workplace" surfaced three root obstacle clusters:

**1. Stigmatization — "the second prison":**

At work: the assumption of discrimination preceded actual discrimination. One ex-inmate at a car-washing company accused the supervisor of prejudice when not assigned cash-handling tasks — until new hires joined and received identical treatment. Low starting pay was interpreted as prison-record bias, not lack of experience.

The negative branch (Fig. 27-2): "Take PNP government job → I have no experience → low salary → not enough money → low self-esteem → I feel lousy → I have lost confidence → I might go back to drugs → I need more money → I must break some laws → I will end up in prison → I will lose my freedom." A government-assistance job, intended as support, became via unchecked logic the predicted root cause of reoffending.

At home: families estranged after years of delinquency; each side expected the worst. One inmate refused to return home until he could "prove himself." After Cloud session identifying his mother's underlying need as "not wanting to be hurt again" (not hatred), he went home and said: "I have nothing to offer. All I can give is just a kiss." Two years later, the family unit was still intact.

**2. Negative peer pressure:**

Negative peers are the *de facto* family — providing emotional security, financial support, and belonging that actual families could not. The CRT skeleton (Fig. 27-4) traced to the core: "We want to feel good → We lack self-esteem / We lack family support → We find negative peers for support → We are easily influenced → We keep doing bad things → Rehab program does not succeed." Parallel branch: "We want to enjoy now → We do not think about the future → Illegal jobs satisfy need for money → We feel famous/recognized." Both converge at rehab failure. Unless the need for belonging is met through positive channels, negative peer ties are nearly impossible to break.

**3. "Face" (Asian concept of *malu*/shame):**

For inmates with little positive achievement, protecting face becomes a disproportionate driver of behavior. Two incidents:
- Inmate committed robbery to pay a best friend's hospital bill: "In order to be 'the man' — I must steal." Never considered alternatives (government assistance, hospital social worker) because he was driven by the need to *appear* loyal, not just to *be* so.
- Inmate rioted after a gang member "stared at him": felt he had "no choice but to steal a vehicle and go save his friend." The justice behind his imprisonment was completely invisible to him.

> **Key pattern**: extreme and apparently irrational behavior is always logical from within the actor's assumptions. Behavior only changes when assumptions are surfaced and examined.

#### What to Change to: Why TOC?

Three characteristics made TOC the right tool:

**1. TOC tools are Socratic.** Inmates are lecture-immune — told what to think and do by parents, teachers, and prison officers since childhood. Like smokers, they know the consequences of their actions and act anyway. TOC gives them freedom to use their own words, develop their own solutions privately, and own those solutions fully. When they reach conclusions themselves: "it is an enormous sense of accomplishment because they feel like they helped themselves." One inmate: "You can control how I behave, but you cannot control my mind."

**2. TOC tools cross all boundaries.** Generic enough for all backgrounds; specific enough for each individual's particular conflict. Works equally for a marital dispute, a workplace frustration, a drug temptation, and a family reunion anxiety — all with the same logical scaffolding.

**3. TOC believes everyone is basically good.** Bad actions result from illogical choices made to meet valid underlying needs. This removes the cycle of self-blame that keeps offenders trapped. Accepting that an action was a mistake in logic — not proof of permanent moral failure — opens the possibility of genuine change.

#### How to Cause the Change: Curriculum Design

**5-step marketing process** (6 of 18 hours — one-third of the course — spent on buy-in alone):

1. *Communication*: PRT framework applied in focus groups — officers and inmates separately — plus consultations with ex-inmates, families, counselors, employers, prison fellowships
2. *Customization*: workshop titled "Reintegration" (not "TOC") — focused on work rather than self-examination, reducing intimidation
3. *Validation*: continuously asking "why?" at each step, reawakening questioning ability dormant from incarceration
4. *Secure environment*: no uniforms or prison officers in the classroom; closed confidential circle; CCTV and alarms external
5. *Time allocation*: "The more time that we spent on buy-in, the faster the teaching of the tools went. For most participants, this first 6 hours proved to be the most invaluable part of the course."

**Core curriculum: necessity logic and sufficiency logic first, tools second.**

**Teaching Necessity Logic (foundation for EC and PRT):**

*The Potato Experiment*: One clear container = our life. Mixed potatoes (largest first) = our needs in order of importance. Rice and water = our wants. The container fills with potatoes; rice fills gaps; water fills remaining space. Over time, water is absorbed by rice, rice expands, **potatoes pop out**. Lesson: unless we actively prioritize our needs, wants crowd them out — rice and water are easy to pour in but nearly impossible to remove once absorbed.

**Crime-need validation table:**

| NEED (In order to...) | WANT (I must...) |
|-----------------------|-----------------|
| Have money | Steal, traffic drugs, rob |
| Have respect / prove myself / impress others | Riot (fight) |
| Feel good / relieve stress / enjoy | Consume drugs |
| Be accepted | Join a gang |

In almost every case where money was the stated need, deeper questioning revealed the real need was self-esteem, peer admiration, or avoidance of hard work. Sitting on concrete: "The group's conclusion was that perhaps easy money was not so easy after all!"

**Finding alternative ways to meet the need** (injections):
- "In order to feel the adrenalin high — I must run." Former school athlete who used drugs for the rush. Now still running and clean, contacts the trainer periodically.
- "In order to look cool — I must steal the watch." Standing in prison uniform and rubber slippers, he suddenly realized: changing his hairstyle or becoming a good dancer would also look cool.
- "In order to have fun — I must tattoo my head." Tattooed his forehead the night before release. Now free, still calls: "I'm still on my quest to have fun."

**Teaching Sufficiency Logic (foundation for Logic Branch):**

Two failure modes leading to crime:
1. *Failure to understand full consequences*: intuition is limited to personal experience; the logic branch extends consequence chains beyond self
2. *Failure to validate predicted effects*: blindly following peers' predictions without checking

Drug trafficking diagram (Fig. 27-10): "I traffic drugs → 50 clients addicted → each copies me → 2,500 at second level → their families suffer → they get arrested → exponential suffering." The class was shocked. "Never before had they considered those who they did not know or could not see." This is the butterfly effect applied to crime: one person's decision multiplies through social networks.

**Win-Win:** Asian culture challenge — confrontation risks face loss; natural responses are avoid/comply/give-in/compromise (all win-lose). Role-play demonstrated the outcome of each strategy: every one created resentment, repetition, or deeper conflict. Once students saw the long-run consequence of win-lose with their own eyes, they became receptive to win-win.

#### Results

**Quantitative** (verified by Singapore Corporation of Rehabilitative Enterprises, independent of TOC):
- Historical 3-month job retention: 20%
- Post-pilot 3-month job retention: **59%** (threefold increase)

**Qualitative** (inmate Likert scale feedback: mean 5.75/6.0; Q13 "I would recommend other inmates": 5.85/6.0):
- "This is the best thing that has happened to me in prison. If I attended the course during my first sentence, I would not have come back to prison again."
- "It enables me to discover the missing pieces of the puzzle I've been searching for all these years. At last I got an answer to my agony."
- "Creates a clear picture of why I have failed so many times so that I can better understand where my flaws are."
- "Most important it helps us to *think wisely* (which many of us do not usually do) and ask ourselves *why* (which we never thought of asking)."

**Trainer feedback:** "They were hopeful because their thinking had begun and they were able to reason within themselves. Some broke free from mindsets and their behavior changed immediately."

**Government** (Singapore Senior Minister of State for Foreign Affairs, Yellow Ribbon Job Fair, Nov 1 2006): "This programme uses simple and logical tools to question the assumptions underlying conflicts in one's life so as to enable one to make correct decisions in life. This is useful for offenders as it helps them to remove their self-created barriers towards employment."

**Follow-on:** Extended to young offenders (14-21), prison officers, prison counselors and psychologists, after-care workers. Later applied to People with Disabilities (PWDs) and CPA Australia professional development.

> "Instead of asking 'why?', perhaps we should be questioning our assumptions as to 'why not?'" — Christina Cheng

---

---

*See also: [[07-performance-measures|Performance Measures]], [[09-continuous-improvement|Continuous Improvement, Auditing, and Holistic Implementation]]*
