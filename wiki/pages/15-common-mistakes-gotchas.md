# Common Mistakes and Gotchas

These are the places where smart people most commonly get TOC wrong.

### Mistake 1: Identifying the Wrong Constraint

**The trap:** Assuming the constraint is where the queue forms. Queues form *before* the constraint, but they also form before bottlenecks *caused by policy*.

**Example:** A hospital has long patient wait times. The visible queue is in the waiting room. Managers add waiting room capacity. Result: no improvement. The actual constraint is discharge approval, which is backed up because the attending physician is not available before 2pm.

**Fix:** Use CRT to trace UDEs (long waits, poor throughput) back to their root cause before assuming you've identified the constraint.

### Mistake 2: Elevating Before Exploiting and Subordinating

**The trap:** The first reaction to a bottleneck is to buy more capacity. This is often unnecessary and expensive.

**Rule of thumb:** Before spending a dollar to elevate, ask: "Is the bottleneck fully utilized on the right work? Is everything else subordinated to it?" Most constraints have 20-40% capacity available if exploitation and subordination are done properly.

### Mistake 3: Implementing CCPM Without Removing Local Task Metrics

**The trap:** Implementing CC scheduling while still measuring resources on individual task completion dates. Resources will still sandbag and engage in student syndrome — the system is unchanged.

**Fix:** When implementing CCPM, simultaneously remove individual task due dates as performance metrics. Measure only project buffer consumption and project delivery. This is politically difficult but non-negotiable.

### Mistake 4: Setting Buffer Size Without Understanding Variability

**The trap:** Using the "50% rule" mechanically for all projects. This ignores:
- Projects with very high variability (R&D, first-of-kind) need larger buffers
- Projects with well-understood, repetitive tasks can use smaller buffers
- Multi-project environments need scheduling buffers that account for cross-project resource contention

**Fix:** Use buffer sizing as an adaptive process. Start with 50%, observe buffer consumption patterns, adjust based on experience.

### Mistake 5: Confusing the Goal with Necessary Conditions

**The trap:** "Our goal is customer satisfaction / quality / safety / employee wellbeing." These are *necessary conditions* for long-term success, not goals.

**Why it matters:** When you optimize for a necessary condition instead of the goal, you sub-optimize. A hospital that optimizes for patient satisfaction (NC) may give patients everything they ask for, including unnecessary treatments, destroying the system financially. The goal is *good health outcomes at sustainable cost* — patient satisfaction is a NC.

### Mistake 6: Applying TOC Tools in Isolation

**The trap:** Implementing DBR without changing accounting measures (overhead absorption incentivizes overproduction). Or implementing CCPM without addressing the multi-project portfolio (one project's buffer management doesn't help if the resource contention across projects is unmanaged).

**Fix:** Always ask: "What else in the system will conflict with this change?" Use the FRT/NBR process to identify conflicts before they materialize.

### Mistake 7: Treating the Evaporating Cloud as a Compromise Tool

**The trap:** Using the EC to reach a compromise between two positions. "Both sides have valid points, so let's split the difference."

**Fix:** The EC is not a compromise tool. It is a *conflict dissolution* tool. The goal is to find the injection that makes the conflict evaporate — where both sides get 100% of what they need because the underlying assumption creating the conflict was wrong.

### Mistake 8: Measuring Buffer Consumption Without Taking Action

**The trap:** Implementing buffer management reporting, watching buffers go red, and doing nothing because the action required is politically difficult.

**Rule:** Buffer management only works if the system *responds* to buffer signals. A red project buffer must trigger visible management action — reassignment, overtime, expediting upstream. If management watches buffers go red and takes no action, the system learns to ignore buffer signals.

---

---

*See also: [[14-glossary|Glossary of Key Terms]], [[16-goldratt-reading-roadmap|Goldratt Reading Roadmap]]*
