# KIT Technical Docs Writer

`kit-technical-docs-writer` is a Claude skill for writing and reviewing technical documentation and proposals for Karooth IT (BD) Limited (KIT). It gives Claude one writing standard, document templates, a quality rubric, and a fact base of KIT company and project details with a verification label on each claim. KIT engineers, business analysts, and the tender and proposal team use it to produce docs and bid sections that are consistent and that procurement evaluators can check.

## When to use it

Use the skill for:

- READMEs, setup guides, tutorials, how-tos, and runbooks for KIT systems.
- API, configuration, schema, and device or SDK integration references.
- Design docs, RFCs, specs, and migration plans that need review before a decision.
- Technical sections of RFP, RFQ, EOI, and QCBS proposals.
- Capability statements that cite KIT projects, hardware partners, or staff.
- Reviews of existing KIT documentation against the rubric.

## When not to use it

- Marketing copy, brochures, or social media posts. The skill forbids promotional language.
- Status reports.
- Records of decisions that are already made.
- Documents for other companies. The fact base in Appendix A describes KIT only.

## Quick start

1. Create a folder named `kit-technical-docs-writer`.
2. Rename `kit-technical-docs-writer-skill.md` to `SKILL.md` and put it in that folder. Claude reads the skill only from a file named `SKILL.md`.
3. Add this `README.md` to the same folder (optional).
4. Zip the folder and upload it as a skill in Claude, if your organization allows custom skills.

The folder should look like this:

```text
kit-technical-docs-writer/
├── SKILL.md
└── README.md
```

Then ask Claude for a document. For example:

```text
Write a README for the SNSOP attendance service. The audience is a new backend
engineer. Here is the module's application.yml and controller code: [attach files]
```

Expected result: a README that starts with a one-paragraph definition, lists prerequisites before commands, puts configuration in a table, and ends with a short report giving the audience, the content type, the sources used, a rubric score, and any `[source wanted]` markers.

## What the skill contains

| Part | Contents | Use it for |
| --- | --- | --- |
| Part 1: Language rules | Style rules, banned words and constructions (including em dashes), Markdown conventions | Every document |
| Part 2: Workflow | Eight steps from naming the reader to the final report, plus a table of document types with KIT examples | Choosing the right document type |
| Part 3: Page patterns | README, reference, security, device and SDK, design doc, Why & What box, proposal sections | Structuring a specific page |
| Part 4: Truth rules | How to handle unsourced, conflicting, and volatile facts | Any claim about KIT, a client, or a system |
| Part 5: Editing rules | Rules for splitting pages, warnings, and media | Rewrites and reviews |
| Part 6: Quality rubric | Ten dimensions scored 0 to 2 | Deciding whether a document is ready to publish |
| Part 7: Completeness check | Five vagueness defects and a style check | Final check before handover |
| Part 8: Final report | What Claude reports after writing | Reviewing Claude's output |
| Appendix A: KIT fact base | Corporate details, service lines, hardware partners, delivery lifecycle, project portfolio, due diligence items | Company and project claims |
| Appendix B: Glossary | AFIS, NFIQ, QCBS, SNSOP, and related terms | Defining terms in documents |

## How verification labels work

Each project in Appendix A.5 has a verification label. The label decides how Claude phrases a claim for external readers such as evaluators, donors, and clients.

| Label | Meaning | Example phrasing |
| --- | --- | --- |
| Directly verified | A government portal or procurement record names KIT | "KIT developed and maintains the BIAM TMS." |
| Corroborated | Independent records support KIT's role, but none name KIT as the contractor for every part of the work | "KIT delivered the biometric enrolment and MIS layer for SNSOP." |
| Partial | KIT took part in a platform that several vendors built | "KIT contributed enhancement work to the national GRS." |
| Self-disclosed | The only source is KIT's own website | "KIT reports delivering MIMS." |

When a fact has no source, Claude keeps it and marks it `**[source wanted: ...]**`. Find the source or remove the fact before you submit the document.

## Maintaining the fact base

Appendix A goes out of date over time. Update it when any of these change:

- Headcount, office addresses, or contact details.
- New contract awards, completion certificates, or e-GP notices.
- World Bank Implementation Status Reports for SNSOP (beneficiary and household counts).
- Partner status with DERMALOG, Neurotechnology, HID, or Morpho.
- BASIS membership or ISO certification. Neither is confirmed in public records as of December 2026.

Give every volatile figure an "as of" date. Remove facts that are no longer true instead of keeping them with caveats.

## Limitations

- Claude cannot verify facts against private KIT records. It relies on Appendix A and the files you give it.
- The skill does not replace a buyer's required template. When an RFP sets a format, Claude follows that format and applies the skill's rules within it.
- The founding year (2013, 2019, or 2023), office addresses, and workforce size conflict across sources. Attach the certificate of incorporation and trade licence when a buyer asks for them.

## Sources

The skill merges three inputs:

- A general technical documentation standard based on the Mintlify guides and the Diataxis content types.
- A design-doc standard covering proposals, RFCs, the Why & What box, and the completeness check.
- The Karooth IT (BD) Limited institutional company profile and capability statement.
