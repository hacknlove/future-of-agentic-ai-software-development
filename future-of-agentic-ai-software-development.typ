// fonts
#let body-font = "Special Elite"
#let header-font = "Oswald"
#let monospace-font = ("Liberation Mono", "Consolas", "Courier New")

// colors
#let c-paper = rgb("#f3eed1")
#let c-ink = rgb("#1a1f1c")
#let c-pip = rgb("#1f7a3d")
#let c-muted = rgb("#3a403c")
#let c-rule = rgb(26, 31, 28, 64)   // approx 0.25 alpha
#let c-panel = rgb(31, 122, 61, 20) // approx 0.08 alpha
#let c-stamp = rgb(242, 193, 78, 50) // approx 0.2 alpha

#set page(
  paper: "a4",
  margin: (x: 18mm, top: 18mm, bottom: 20mm),
  fill: c-paper,
)

// Strong text styling (since Special Elite lacks bold)
#show strong: set text(font: header-font, weight: "bold")

#set text(
  font: body-font,
  fill: c-ink,
  size: 11.5pt,
)

#set par(
  leading: 0.8em,
  justify: true,
)

// Link styling
#show link: it => {
  set text(fill: c-pip)
  underline(stroke: (thickness: 1pt, dash: "dotted", paint: c-pip.lighten(40%)), it)
}

// Heading styling
#show heading.where(level: 1): it => {
  set text(font: header-font, size: 28pt, weight: "regular", spacing: 0.06em, hyphenate: false)
  show " ": h(0.35em)
  set align(center)
  block(
    width: 100%,
    stroke: (bottom: 2pt + c-pip),
    inset: (bottom: 0.35em),
    below: 0.45em,
    above: 1.2em,
    upper(it.body)
  )
}

#show heading.where(level: 2): it => {
  set text(font: header-font, size: 18pt, weight: "regular", spacing: 0.06em, hyphenate: false)
  show " ": h(0.35em)
  block(
    width: 100%,
    stroke: (left: 6pt + c-pip),
    inset: (left: 10pt),
    below: 0.8em,
    above: 1.2em,
    upper(it.body)
  )
}

#show heading.where(level: 3): it => {
  set text(font: header-font, size: 14pt, fill: c-muted, weight: "regular", spacing: 0.06em, hyphenate: false)
  show " ": h(0.35em)
  block(
    below: 0.8em,
    above: 1.2em,
    upper(it.body)
  )
}

// Blockquote styling
#let blockquote(body) = {
  block(
    fill: c-panel,
    stroke: (left: 6pt + c-pip),
    inset: (x: 0.9em, y: 0.8em),
    outset: 0pt,
    width: 100%,
    above: 1em,
    below: 1em,
    body
  )
}

// Image styling
#show image: it => {
  align(center, block(
    fill: rgb(0, 0, 0, 5), // very transparent black
    stroke: 1pt + c-rule,
    inset: 6pt,
    above: 1.5em,
    below: 1.5em,
    it
  ))
}

// Content

// Content


= Future of Agentic Software Development

#image("./images/header.jpg")

We cannot shape the future unless we first understand the past and the present.

So first, let's look at what software development was like before AI.

== Before AI

=== Big picture

1. The product team analyzes the market and tells developers what to build.
2. Developers build it and deploy it.
3. Repeat.
#pagebreak()

=== Product Team (low-resolution)

1. Product curates market information into ideas that are then prioritized.
2. Winning ideas are refined with more information and eventually discarded, postponed, or sent to development.
3. Before sending work to development, the product team creates detailed specifications for what needs to be built, including just enough of the "why" for context. This allows a productive feedback loop between product intent and engineering constraints.

#image("./images/before-ai-big-picture.jpg")
#pagebreak()
=== Technical Team

1. Project management keeps track of what needs to be built.
2. There is a planning step to refine the information and make it actionable.
3. A developer iterates on a task until they think it's ready to move to the next step.
4. Other developers review it and provide feedback; additional iteration might be needed.
5. The code is deployed to a staging environment.
6. QA tests the code, reports bugs, and updates the task status, either making it ready for production or reporting bugs back to developers.

#image("./images/before-ai-technical-team.jpg")
#pagebreak()
== With AI (Current state)

=== Big picture

At the big-picture level, AI is mostly transparent. It doesn't change what the overall process looks like or how teams interact: each team still does its own work, and AI is simply a tool that may be used internally.

The product team may or may not use AI to analyze market data and generate ideas. Maybe ideas arrive faster or write-ups are more detailed - but from the outside, you still can't really tell.

The same is true for development: AI might generate code, but externally the process looks identical. It may be faster, but it's fundamentally unchanged.

AI doesn't change how the product and development teams work with each other - with one exception we will cover in the next section.

=== Product Team (the exception)

This document focuses on the development side, so we won't go deep into how product teams use AI internally. This section will only highlight one exception worth calling out because it changes one of the ways product and development collaborate.

AI helps product teams generate richer, working prototypes (sometimes even MVPs). They use these internally to iterate and validate ideas - and, more importantly, share them with the development team.

An image is worth a thousand words, and a working prototype is worth a million.

#image("./images/now-big-picture.jpg")
#pagebreak()
=== Technical Team

Within the technical team, the same pattern holds: AI is mostly transparent. It doesn't change the overall workflow, but it does help individuals move faster.

1. The developer grooming tickets may use AI to clarify requirements and tighten up the description.
2. The developer implementing the task may use AI to write code, tests, and documentation.
3. Reviewers may use AI to sanity-check changes and spot issues earlier.
4. QA may use AI to automate parts of test creation and execution.

Most of this help happens "per person" and doesn't fundamentally change how the team coordinates.

This transparency it's not only to the outside world, but also within the team itself, which prevents AI from becoming a first-class participant in the workflow.

One notable exception is code review: AI feedback often lives in a shared place that everyone can read, turning it into a shared artifact rather than private help.

#image("./images/now-technical-team.jpg")
#pagebreak()
== What's missing?

At the individual level, AI already makes a big difference - so much so that a solo builder can sometimes ship a non-trivial prototype, tool, or feature with minimal human help.

But on large projects that require many people, the impact is still mostly local: one person ships faster, while the team still coordinates the same way.

What we are missing is workflow design at the team level: explicit ownership, shared artifacts, clear gates, and escalation paths. Without it, AI mostly makes individuals faster while leaving the team stuck with the same review bottlenecks and unclear ownership.

Two simple mechanisms do most of the work:

- *Routing*: default ownership and handoff rules (human vs agent vs hybrid).
- *Shared surfaces*: where artifacts land so they're visible and reviewable inside existing governance (tickets, PRs, CI, docs).

Together, they answer two practical questions: who starts the work, and where does the work show up for everyone else?

Here's what that looks like in practice.

Example: a ticket is created with acceptance criteria and a rough risk tag (low/medium/high).

By default, an agent proposes a plan and opens a small PR linked back to the ticket. A human reviewer focuses on trade-offs, scope, and failure modes.

For high-risk work, the default rule is simple: no merge without explicit human sign-off.

When CI fails, the failure is summarized directly on the PR. Based on risk, either an end-to-end owner carries it through, or a phase owner takes over the next step.

== Where adoption is happening

The transition is already underway, but it is moving along two adoption paths.

Path 1 (solo builders): speed.

Early adopters are disproportionately individuals experimenting solo. They optimize for *time-to-ship*, so the most demanded tools are the ones that help close an end-to-end loop: idea → plan → code → tests → pull request (or equivalent) → deploy.

This **market pull is not proof of optimality**. It's proof of demand: early adopters buy what collapses the loop fastest.

Path 2 (teams): governance and shareability.

Teams can't just optimize for speed. They also optimize for auditability, shared understanding, and blast-radius control - which is why adoption tends to favor tools that preserve accountability and fit existing approval structures.

The split isn't clean. Individuals also use phase agents, and teams also build end-to-end loops. The difference is what each environment optimizes for by default.

A "phase agent" is an agent that specializes in one workflow stage (review, CI triage, QA) and posts its output as a shared artifact.

A useful pattern is **phase-specific agents** that slot into an existing workflow and leave auditable artifacts:

- **PR review agent:** leaves review comments and suggested patches directly in the pull request.
- **CI triage agent:** turns failing logs into a short diagnosis and next actions, posted to the PR or ticket.
- **QA agent:** converts acceptance criteria into runnable scenarios/tests, linked back to the ticket.

So we get a hybrid present: end-to-end agent loops for speed on low-risk work, and phase-specific agents for coordination.

The next step isn't one big flip to full automation. It's expanding the set of routing choices teams can treat as normal without increasing operational risk.

For example: agent-first drafts that are allowed only for low-risk changes, or only within a scoped set of files.

In the following sections, we'll describe a target state we can start building toward now - and how two operating modes can coexist depending on risk, work type, and team culture.

== Future of AI in Software Development

This chapter describes that target state in more detail.

=== Big picture

So far, AI mostly shows up as a personal tool. Teams still operate the same way, but individual contributors move faster.

This creates an in-between state: AI exists, but it often sits "behind" a person. Work is still routed to humans first, and AI is pulled in for specific tasks - usually outside the team's shared workflow.

#image("./images/current-team-work.jpg", width: 75%)
#pagebreak()
In the vision we're building toward, routing does not flip from human-led to agent-led all at once. Teams gradually add new default paths they can trust: agent-first for some classes of work, human-first for others, and hybrid by design for the rest.

More tasks begin with an agent, but they don't disappear into a black box. They produce reviewable intermediate artifacts (plans, diffs, tests, reports). Humans step in to set direction, make trade-offs, and take responsibility - especially where the work is novel, ambiguous, or high-risk.

The shift is less "humans stop editing" and more "humans stop starting from blank pages."

#blockquote[
  *Assigned agent to the ticket*
  
  As soon as a ticket enters the project management system, an AI agent picks it up. That ticket agent stays with the ticket throughout its lifecycle, keeping context and coordinating work between humans and specialist agents as needed.
]

The goal isn't zero manual work. It's default automation with explicit checkpoints and overrides.

The human role is to guide, oversee, and refine the work done by AI agents.

#image("./images/future-team-work.jpg", width: 75%)
#pagebreak()

=== Two operating modes: E2E owners vs Phase owners

These modes coexist. The difference is where you draw the ownership boundary: at the ticket, or at the phase.

1. *E2E owners (speed mode)*
   - One person is accountable for the ticket outcome end-to-end.
   - They coordinate agents to move the work from idea to deployment.
   - Best for: small changes, clear requirements, low-to-medium risk.

2. *Phase owners (reliability mode)*
   - Ownership is split across workflow phases (spec, implementation, review, QA, release).
   - Each phase owner uses specialized agents to maximize quality and consistency in that lane.
   - Best for: high-risk systems, regulated environments, large teams, long-lived codebases.

== Product Team

#blockquote[
  Final refinement and the feedback loop with engineering happen through the ticket agent (or alongside it).
  
  Both teams can interact with the ticket agent - and with each other through the ticket - to clarify questions, propose alternatives, and negotiate trade-offs.
]

The output of the product team is no longer just a static specification. It is also a ticket agent whose context includes the rationale behind decisions, the constraints considered, and the open questions that remain. That context is built up while using the agent to produce a ticket description with a clear goal, relevant context, explicit requirements, and concrete acceptance criteria.

#image("./images/future-big-picture.jpg")
#pagebreak()
== Technical Team

*Goals:*

- *Shared context*: shared agents with shared context reduce miscommunication and misalignment.
- *Visibility*: reviewers can see what happened earlier (and why) and iterate directly with the relevant agents.
- *Saving human time*: human-in-the-loop actions and reviews focus on high level judgment and decision-making, after an agent has verified the previous output.

*Workflow:*

#blockquote[
  1. A developer is assigned as the ticket owner and is responsible for it end-to-end (progress, coordination, and the final call to ship).
  2. The developer ensures the ticket is "ready to execute": clear goal, relevant context, explicit requirements, concrete acceptance criteria, and any known constraints or dependencies.
  3. In a human-in-the-loop step, the developer works with the ticket agent to produce an implementation plan, add missing technical context (constraints, trade-offs, guardrails), and split the work into subtasks when useful.
  4. In an autonomous step, the ticket agent spawns specialist agents (implementation, review, release, QA) to execute the plan and open a pull request with code, tests, and documentation, aiming to meet the acceptance criteria.
  5. The developer reviews the output, runs builds/tests, and iterates with the ticket agent until the change is ready for human team review.
  6. A reviewer specialist agent performs a full pass (code review plus automated checks) and surfaces concerns, iterating with the relevant specialist agents as needed.
  7. The team reviews the change, provides feedback, and requests iterations as needed (to the reviewer specialist agent, to the ticket agent, or directly to the developer, depending on the nature of the feedback).
  8. Once approved, a release/orchestration specialist agent deploys to staging, produces a QA-ready build, and starts a QA specialist agent.
  9. The QA specialist agent generates and runs tests based on the acceptance criteria and the actual code changes, proposing additional edge cases.
  10. The QA team validates the change, guiding the QA specialist agent into more scenarios and performing manual tests where needed.
  11. Once everything is green, the developer deploys to production, and the agent stays on watch for a period of time, monitoring logs and key metrics and escalating anything unusual to the developer for investigation and action.
]
#pagebreak()
*About visibility:*

The ticket becomes the source of truth and the communication hub throughout the process. Workflow-level agents and humans coordinate through it, and key artifacts (plans, code, tests, reports) are attached to it for visibility and traceability.

Personal, non-workflow agents (the ones a developer might use privately) can still benefit from the shared context, but by default they should not push information back into the ticket.

At this level of scope, it is often better for personal tools to stay transparent than to introduce unsolicited visibility into the internals of individual work. Most of the time, that kind of data just adds noise and confusion for workflow-level agents.

Pursuing that kind of visibility can easily turn into micromanagement rather than coordination.

#image("./images/future-workflow.jpg")

== Technical Roles and Skills for the Future

More than ever, being technical is not primarily about writing code. It's about understanding the technology well enough to make good decisions - and communicating those decisions effectively to others (including AI agents).

It's not about personally producing every final deliverable. It's about understanding the process, the trade-offs, and the implications of each decision.

Agents still lack durable long-term memory, and they don't learn continuously from your organization's lived experience in the same way humans do. Humans can incorporate experiences into their mental model without having to carry everything in a context window.

That means humans remain responsible for holding the long-term, big-picture context - and keeping direction aligned with the vision and goals.

The faster we move, the more important it becomes to steer well, and we need to do it together as a team.

#image("./images/final.jpg")

== Summary

- *Team Integration:* The greatest value of AI is unlocked when it becomes a first-class participant in team workflows, not just a personal tool.
- *Shared Context:* Individual AI support remains valuable, but is vastly more powerful when connected to a shared project state.
- *Human Role:* We evolve from pure implementers to architects—guiding, overseeing, and refining the output of autonomous agents.
- *Strategic Focus:* AI takes over execution and coordination, freeing humans to focus on judgment, strategy, and innovation.

== Vision

This document outlines a blueprint for the future of our development practices. It is an invitation to build workflows that leverage agentic AI to its fullest potential.

I hope this vision aligns our strategic direction and sparks the right conversations for the road ahead.

#align(center, block(
  fill: c-stamp,
  inset: 1.5em,
  radius: 3pt,
  rotate(
    -2deg,
    [
      #set text(font: "Oswald", weight: "bold", fill: c-ink)
      Antonio Fernández Porrúa \
      #set text(font: "Special Elite", weight: "regular", size: 0.9em)
      antonio.porrua\@kodify.io
    ]
  )
))