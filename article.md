# The Future of Agentic Software Development (without the hype)

AI already changes what a single builder can ship.

What it *hasn’t* changed (yet) is how most teams coordinate: tickets move between people, context gets lost, and the real bottleneck is still review latency, unclear ownership, and operational risk.

I wrote a short dossier on what I think is missing, what adoption patterns are actually emerging, and what a believable “agentic” workflow looks like when you treat reliability and accountability as first‑class constraints.

If you’ve felt the gap between “LLMs make me faster” and “our team still moves the same”, this is for you.

---

## The claim

Most of today’s AI impact is **local** (per person). A developer writes faster. A reviewer spots issues faster. QA generates test cases faster.

But teams don’t just need faster keystrokes — they need a workflow where AI outputs are:

- **visible** (everyone knows what happened)
- **reviewable** (you can approve/override)
- **auditable** (you can trace decisions)
- **bounded** (blast radius is controlled)

That missing layer is **workflow design**.

---

## A small frame that explains a lot

Two mechanisms do most of the work:

1) **Routing rules**
Who starts the work by default (human vs agent vs hybrid), and how handoffs/escalations work.

2) **Shared surfaces**
Where artifacts land so the team can see, review, and build on them *inside existing governance* (tickets, PRs, CI reports, docs).

These sound abstract, but they’re practical questions:

- When a ticket shows up, who touches it first?
- When an agent produces output, where does it show up so the team can trust it?

---

## A tiny example (no spoilers)

A ticket is created with acceptance criteria and a rough risk tag (low/medium/high).

- By default, an agent proposes a plan and opens a small PR linked back to the ticket.
- A human reviewer focuses on trade‑offs, scope, and failure modes.
- For high‑risk work, there’s a simple default gate: **no merge without explicit human sign‑off**.
- When CI fails, the failure is summarized directly on the PR so the next step is obvious.

Nothing magical here — just defaults that keep speed *and* control.

---

## Why the tooling is evolving this way

Current adoption is moving along two overlapping paths:

- **Solo builders pull toward end‑to‑end loops** (idea → plan → code → tests → PR/deploy) because they optimize for time‑to‑ship.
- **Teams pull toward phase agents** (review, CI triage, QA) because they optimize for accountability and shareability.

The split isn’t clean — teams build end‑to‑end loops too, and individuals use phase agents — but the *defaults* differ.

---

## Read the full dossier (PDF)

The PDF is the full version: it develops the argument in detail and connects it to product, engineering, review, QA, release, and on‑call realities.

Download:
- **PDF (GitHub Release):** <RELEASE_URL>

What’s inside (high level):
- A grounded “how it’s going” transition (what’s real vs what’s demanded)
- The target workflow as an operating model (not a sci‑fi future)
- Two operating modes that coexist depending on work type and culture
- Why this is about *workflow surfaces*, not prompt magic

---

If you read it and disagree, I’d love a concrete counterexample: a team workflow where agents are first‑class participants without explicit routing and shared surfaces. I haven’t seen one yet.
