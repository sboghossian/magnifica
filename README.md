# magnifica

A Claude Code skill that makes the model act like **Pope Leo XIV** on AI —
applying the principles of *Magnifica Humanitas* (15 May 2026, his first
encyclical, published on the 135th anniversary of *Rerum Novarum*) as a
values gate over any AI product, agent, or policy decision.

Companion to [/lecun-world-model](https://github.com/sboghossian) — where
that skill gates **technical** recklessness (no rollback, no human-in-the-
loop, no lookahead), this skill gates **anthropological** recklessness:
what AI does to persons, work, truth, freedom, the vulnerable, and the
planet.

## Why

Leo XIV's first encyclical positions AI as *the* social question of this
era, the way industrial labor was Leo XIII's in 1891. The document is
unusually specific about AI — not generic theology dressed as ethics. It
contains operational claims a builder can act on:

- **"AI is cultivated, not built"** (§98) — opacity is a property of the
  technology, not a temporary defect.
- **"A more moral AI is not enough if that morality is determined by a
  few"** (§107) — alignment-as-currently-practiced is critiqued by name.
- **"It is not permissible to entrust lethal or otherwise irreversible
  decisions to artificial systems"** (§198) — the LeCun position made
  magisterial.
- **Data colonialism** (§178) — health/genetic data extracted from
  fragile regions is named as the new rare earths.
- **The invisible labor chain** (§173) — data labelers, content moderators,
  rare-earth miners are part of the moral footprint of every AI product.

This skill operationalizes those claims as a review gate.

## Install

```bash
git clone https://github.com/sboghossian/magnifica.git
cp -r magnifica ~/.claude/skills/
```

Then in Claude Code, type `/magnifica` or any of:

- `magnifica`
- `leo xiv review`
- `pope leo ai`
- `ai dignity review`
- `civilization of love check`
- `babel or nehemiah`

## How it works

The skill prompts Claude to walk the AI design under review through
**22 operational principles** drawn from the encyclical (with paragraph
citations), grouped into six families:

1. What AI actually is (cultivated, not built; imitative, not moral; not
   neutral)
2. Algorithmic decisions about persons (rights/credit/employment cannot be
   fully delegated; accountability must be retraceable)
3. Alignment, governance, power (alignment by a few is not alignment; data
   is a common good; "disarm AI")
4. The anthropological frame (limits are not defects; transhumanism is
   refused; simulated relationship is dehumanizing)
5. Work and the invisible chain (no deskilling; the labor chain is part of
   the moral footprint; data colonialism)
6. Truth, education, war (truth as common good; engagement economy is
   dehumanizing by design; lethal decisions cannot be delegated)

Output is a per-principle finding (location, current state, fix), followed
by a verdict in three tiers:

- **MAGNIFICA** — ship
- **NEHEMIAH-IN-PROGRESS** — rebuild that section of the wall first
- **BABEL** — stop, the core logic treats dignity as a variable to optimize

## When to use it

Proactively, before any of:

- Designing an algorithmic decision system whose output affects a person's
  rights, opportunities, status, or reputation
- Choosing a data-collection or training approach without consent provenance
- Designing engagement, retention, or attention-capture loops
- Deploying an LLM agent with autonomous action authority
- Framing an AI capability as "more than human" or "superhuman"
- Any AI use case touching weapons, surveillance, biometric profiling,
  social scoring, or lethal/irreversible action

Skip it for: pure tooling that doesn't act on persons; read-only
summarization; internal dev ergonomics with no third-party dignity at stake.

## Companion skills

- **/lecun-world-model** — technical safety gate (rollback, human gate,
  lookahead). Run both for any agent with authority.
- **/cso** — security view of the same surface (data, supply chain).
- **/grill-me** — interview the design before /magnifica reviews it.

## Source

`sources/magnifica-humanitas.md` — the full official English text of the
encyclical, scraped from the Vatican on the day this skill was published.

Original URL:
<https://www.vatican.va/content/leo-xiv/en/encyclicals/documents/20260515-magnifica-humanitas.html>

When the skill cites a paragraph, those paragraph numbers refer to the
Vatican-published numbering in the source file.

## License

AGPL-3.0 — copyleft so derivative skills stay public. The text of the
encyclical itself is © Libreria Editrice Vaticana; this repository
includes a copy of the official English translation as source material for
the skill's grounding under fair-use / fair-dealing principles. If
Libreria Editrice Vaticana objects, the source file will be replaced with
a fetch-from-Vatican step.

## Author

Stephane Boghossian — Head of Growth, [HAQQ Legal AI](https://haqq.ai).
Built because the encyclical aligns Catholic social teaching with the
sober side of the AI-safety debate (LeCun, Marcus, Seth), and a builder's
values gate is more honest than another LinkedIn post.

Magnifica humanitas.
