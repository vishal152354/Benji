# Critical Chain Project Management

The application of TOC to projects. This is one of the most complete paradigm shifts in the handbook.

### Why Traditional Project Management Fails

Traditional project management uses PERT/CPM (Program Evaluation and Review Technique / Critical Path Method), developed in 1957-1958. The method has fundamental flaws that compound in practice.

**The 8 Structural Problems (single project):**

1. **Variability + Convergence Points** — Paths merge. Statistical math shows merged path completion is always longer than the longest individual path. PERT ignores this.
2. **High Variability on Non-Critical Paths** — A non-critical path with high variance can easily become critical. PERT ignores variance off the critical path.
3. **Scheduling to Time, Not Completion** — Resources are given start dates based on expected prior task completion. When Task A finishes early, Task B waits until its scheduled start date. Early finishes are never leveraged.
4. **Inflated Activity Duration Estimates** — Resources are measured on whether they hit their estimates. They therefore pad estimates to 90-95% confidence levels. If you finish early, you're told your estimate was inflated. If you finish late, you're penalized. Rational response: always pad, never report early finishes.
5. **Early Consumption of Path Slack** — Non-critical paths have slack. PERT assigns this slack to early activities in the chain. Those activities then use it ("work expands to fill the time available" — Parkinson's Law), leaving none for later activities.
6. **Resource Contention** — PERT assumes infinite capacity. Real resources are finite. A resource needed on two tasks at the same time creates delays PERT doesn't anticipate.
7. **Resource Contention and Priority** — When multiple paths compete for the same resource, the order matters enormously. PERT provides no mechanism to determine optimal sequencing.
8. **Variability + Convergence + Resource Contention combined** — All of the above compound each other non-linearly.

**The 7 Structural Problems (multi-project):**

Multi-project environments multiply the above with cross-project resource contention, project priority confusion, and the damage caused by multitasking.

**The Three Behavioral Pathologies:**

Every resource in a traditional project environment learns three survival behaviors:

1. **Student Syndrome** — Named by Goldratt for students who get a deadline extension and don't start until the last minute anyway. Resources don't start early even when they could. The expected start of any slack-having task is the *last possible moment*.

2. **Sandbagging** — Holding completed work until closer to the due date to avoid: (a) having the next task estimate cut, (b) getting assigned more work, (c) being penalized if a later task shows the current task took "too long."

3. **Parkinson's Law** — Work expands to fill the time available. Even without sandbagging, if a resource finishes early, they tend to "improve" the work until the deadline. Features get added. Scope creeps. The task is never "done" until the due date.

> **Key Insight:** The traditional project management system systematically destroys all benefit of early task completion. The system guarantees lateness.

### Critical Chain: The Solution

**CCPM — Critical Chain Project Management** (Goldratt, 1997) solves this with a structural redesign.

**Core Differences from PERT/CPM:**

| PERT/CPM | Critical Chain |
|----------|---------------|
| Critical *Path* (task dependencies only) | Critical *Chain* (task + resource dependencies) |
| Safety in each task estimate | Safety removed from tasks, pooled into buffers |
| Schedule by start/finish dates | Schedule by task completion, work starts FIFO on CC |
| Resource leveling after critical path identification | Resource leveling before CC identification |
| Manage to individual task dates | Manage to buffer consumption |
| Measure resource utilization | Measure project delivery |

**The 6 Steps of CC Scheduling:**

```
Step 1: Build project with safety REMOVED from individual tasks
        (Rule of thumb: use 50% of the "safe" estimate, i.e., the dedicated duration)
        
Step 2: Resolve ALL resource contention (first backward pass)
        Start from end of project, work backward, shift tasks to eliminate resource overlaps
        
Step 3: Identify the Critical Chain (second backward pass)
        Longest chain of task AND resource dependencies
        
Step 4: Insert PROJECT BUFFER at end of CC
        Size = ~50% of total safety removed from CC tasks
        This buffer protects the project completion date
        
Step 5: Insert FEEDING BUFFERS at each merge point
        Size = ~50% of safety removed from each feeding chain
        These protect the CC from non-CC delays
        
Step 6: Insert RESOURCE BUFFERS
        These are zero-duration communication triggers
        They notify resources upcoming on the CC to prepare
        (Not time buffers — just early-warning signals)
```

**Buffer Types Visualized:**

```
[Feeding Chain A]  ----[Feeding Buffer A]--\
                                            \
[CC Task 1]--[CC Task 2]--[CC Task 3]-------[Project Buffer]--[DONE]
                                            /
[Feeding Chain B]  ----[Feeding Buffer B]--/
```

**Buffer Management: The Control Mechanism**

Buffers are the project's "dashboard." Track buffer consumption vs. time elapsed:

```
Buffer Penetration = (Buffer Consumed) / (Buffer Size)
Project Completion = (Tasks Completed on CC) / (Total CC Tasks)

Green Zone (0-33% consumed): No action needed
Yellow Zone (33-66% consumed): Develop contingency plans, increase attention
Red Zone (66-100% consumed): Execute contingency, escalate, take corrective action
```

The magic: this *replaces* detailed task-by-task Gantt tracking with a single health indicator. Managers watch one number per project instead of tracking hundreds of individual task dates.

### Multi-Project Environments

In multi-project organizations, a new problem emerges: resource contention *across* projects. The solution adds one more concept.

**Scheduling Resource (SR):** A resource (typically the most broadly utilized one) whose scheduling governs when new projects can enter the pipeline.

**Scheduling Buffer:** A time buffer inserted before the SR's first task in each project. Prevents new projects from starting until the system can absorb them without overwhelming shared resources.

**Pipelining / Staggering:** Projects enter the system at a rate controlled by the SR's capacity. This seems "slow" but dramatically reduces multitasking, reduces per-project lead times, and improves on-time delivery. It's the manufacturing concept of *not releasing work faster than the bottleneck can process it* — applied to projects.

**Key Metric in Multi-Project CCPM:**

Don't measure individual project managers on whether their project is on schedule. Measure the *portfolio's* on-time completion rate. Local project manager heroics that delay other projects are destructive.

### Implementation Steps (Field Report: Realization Technologies)

Real-world CCPM implementation from the field (7 steps in sequence):

1. **Achieve Management Buy-In** — Get commitment to the three rules before starting
2. **Reduce WIP and implement Full Kitting** — Don't start a project until all prerequisites are ready. This alone dramatically improves performance.
3. **Build Buffered Project Plans** — Apply CC scheduling to existing and new projects
4. **Establish Task Management** — Resources managed by CC priority, not local schedules
5. **Implement Surrounding Processes** — PMO, communication protocols, escalation paths
6. **Identify POOGI (Process of Ongoing Improvement)** — Systematically use buffer data to find recurring problems
7. **Use Superior Delivery as Competitive Advantage** — When you reliably deliver on time, you can charge premium prices

**Three Rules of Critical Chain (simplified):**
1. Pipeline: limit projects in execution to what the system can handle
2. Buffer: discard local schedules, use aggregate (project/feeding) buffers
3. Buffer Management: use buffer consumption to set priorities and trigger interventions

### Lean Six Sigma and CCPM

Lean and CCPM are complementary:
- Lean identifies and eliminates waste (non-value-adding steps)
- CCPM provides the scheduling framework to execute projects in the remaining flow
- The five Lean principles (Specify Value, Value Stream, Flow, Pull, Perfection) translate naturally to the project environment via TOC's flow focus

Key disconnect: traditional Lean focuses on task-level efficiency, which (as we've seen) is the wrong level. CCPM keeps the focus at the *project* (system) level.

---

---

*See also: [[03-throughput-accounting|Throughput Accounting: T, I, OE]], [[05-drum-buffer-rope-manufacturing|Drum-Buffer-Rope (DBR) and Manufacturing]]*
