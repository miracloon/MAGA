# MAGA — Make AI Great Again

A user-side **Harness Engineering** framework for designing reliable human-AI collaboration environments.

## What is this?

When working with AI agents across different interfaces — IDE copilots, chat UIs, CLI tools — users face a recurring challenge: **how to make AI behavior consistently align with intent**, beyond just writing better prompts.

This project approaches the problem systematically through a three-layer model:

| Layer | Core Question | What it Controls |
|-------|--------------|-----------------|
| **Prompt** | How to say it? | Wording, style, constraints |
| **Context** | What to show it? | Information architecture — retrieval, memory, tools, structured documents |
| **Harness** | What environment does it run in? | Runtime boundaries, permissions, feedback loops, multi-agent orchestration |

Each layer subsumes the previous (Harness ⊃ Context ⊃ Prompt), enabling progressively stronger behavioral governance.

## Key Deliverables

The framework produces concrete, reusable artifacts:

- **Skills** — Encapsulated, portable capability units that AI agents can load and execute. Ranges from lightweight Quick Commands (single-file) to full Skills with reference materials.
- **Agent Blueprints** — Structured collaboration systems for projects (roles, navigation, cognitive boundaries, rules), anchored by an `AGENTS.md` entry point.
- **System Prompts** — Curated prompt designs that shape AI behavior in conversational contexts.

## AI-for-AI Nature

A distinctive aspect of this project: **every node in the creation chain — both creator and consumer — is AI**. The user acts as initiator and arbiter. AI performs the design and maintenance work (including maintaining this project itself), and the outputs (skills, prompts, blueprints) are ultimately consumed by AI as well, often feeding into deeper downstream AI chains.

This creates unique challenges, particularly **dimensional collapse** — where AI mistakes content *about* AI instructions for instructions *directed at itself*. The project develops explicit models (a "dimension model" distinguishing management-layer vs. content-layer positioning) to address this.

## Design Philosophy

The project follows a set of shared principles:

- **Intent-driven** — Describe *what* you want, leave *how* to the AI
- **Constraints must justify themselves** — If removing a rule doesn't degrade behavior, it shouldn't exist
- **Correct, not prescribe** — Don't define AI capabilities; only correct native biases that conflict with user intent
- **Architecture over instruction** — Prefer structural constraints ("an environment where X can't happen") over behavioral directives ("don't do X")

## Project Structure

```
MAGA/
├── philosophy.md            # Design philosophy (shared baseline)
├── methodology/             # Design methods, processes, deliverable definitions
│   ├── overview.md          # Methodology navigation & routing guide
│   ├── agent/               # Agent blueprint design
│   ├── skill/               # Skill design (incl. Quick Commands)
│   ├── system-prompt/       # System-prompt design
│   └── harness-beta/        # Harness-layer methodology (exploratory)
├── output/                  # Actual deliverables produced from methodology
│   ├── skills/              # Skill instances
│   ├── system-prompts/      # System-prompt instances
│   └── commands/            # Quick command instances
├── cases/                   # Analytical observations of AI behavior
└── experiences/             # Practitioner notes and usage insights
```

## Token Usage

This is a high-frequency, AI-intensive project. Daily workflows include:

- **Methodology iteration** — Evolving design guides through AI-assisted discussion and refinement
- **Skill creation & testing** — Building and validating reusable AI skill units
- **Behavioral case analysis** — Studying AI behavior patterns with detailed, multi-turn conversations
- **Content maintenance** — AI-assisted documentation hygiene across the knowledge base

The AI-for-AI nature means token consumption compounds: creating a skill involves methodology consultation, drafting, self-review, and sometimes recursive refinement — all through AI.

## License

This project is primarily a knowledge base and methodology framework. All content is original work.
