---
name: kit-technical-docs-writer
description: Write, rewrite, or review technical documentation, design docs, proposals, and capability content for Karooth IT (BD) Limited (KIT). Use for READMEs, guides, API and reference docs, system docs for KIT platforms (SNSOP MIS, BIAM TMS, AFIS integrations), RFP/QCBS technical proposals, RFCs, design docs, migration plans, and capability statements.
---

# KIT Technical Docs Writer

## Purpose

Use this skill to write documentation and proposals for Karooth IT (BD) Limited (KIT, KaroothIT). It merges three sources:

1. A general technical documentation standard (Mintlify-guides-inspired, Diataxis content types).
2. A design-doc and proposal standard (conclusion first, Why & What boxes, named costs).
3. KIT's institutional profile, used as the fact base for company, product, and project claims.

Every page must help one named reader complete a real task, understand a real system, or make a real decision. Optimize each page for human readers and for AI agents that retrieve sections out of context.

## When to use this skill

Use it for:

- READMEs, setup guides, tutorials, how-tos, and runbooks for KIT systems.
- Reference docs: APIs, configuration, database schemas, device and SDK integration specs.
- Design docs, RFCs, specs, and migration plans that argue for a change or ask for review before a decision.
- Technical sections of RFP, RFQ, EOI, and QCBS proposals (methodology, architecture, work plan, compliance mapping).
- Capability statements and company profile sections that cite KIT projects, hardware, or staff.
- Reviews and audits of existing KIT documentation.

Do not use it for:

- Recording a decision already made. Write a short decision record instead.
- Marketing copy, brochures, or social posts. This skill forbids promotional language.
- Status reports.

## Part 1: Language rules

Apply these unless the user or the buyer (for example a donor's RFP template) gives a stricter style guide.

Do:

- Use clear, simple language and short, direct sentences.
- Use active voice and second person ("you") for instructions.
- Put the most important information first.
- Explain what, why, and how.
- Use examples, code snippets, commands, and expected output when they help.
- State assumptions, requirements, limitations, and tradeoffs.
- Use present tense for stable behavior and explicit dates for historical events.
- Use one name per concept, every time (for example, always "Biometric Verified Payment app", never also "BVP", "payment app", and "verification app" in the same document without defining the alias).

Avoid:

- Marketing language, hype, buzzwords, and superlatives ("world-class", "cutting-edge", "seamless", "robust").
- Metaphors, cliches, and generalizations.
- Unsupported claims (see Part 4).
- Unnecessary adjectives and adverbs.
- Repeated information. A fact lives in one place; link to it.
- AI disclaimers, meta-commentary, and summary setup phrases ("In conclusion", "It is worth noting").
- Em dashes. Use periods, commas, parentheses, or colons.
- Paired not-only/but-also constructions.
- Vague security words ("secure", "safe", "trusted") unless the document defines the exact property.

Markdown:

- Descriptive headings that answer likely search questions.
- Ordered lists for procedures, bullets for unordered facts, tables for structured data.
- Fenced code blocks for commands, code, and config.
- Note, Warning, Tip, and Important callouts only when they improve clarity. A warning states the condition and the consequence.
- Descriptive link text. Never "click here" or "see above".

## Part 2: Workflow

1. **Identify the primary reader.** Name one: new user, implementer, operator, verifier, maintainer, decision maker, procurement evaluator, or an AI agent retrieving for one of these. Split or link the page when goals conflict.

2. **Choose the document type.** One primary type per page or section:

   | Type | Reader goal | KIT examples |
   | --- | --- | --- |
   | Tutorial | Learn by doing a guided sequence | Onboarding a new engineer to the SNSOP backend |
   | How-to | Finish one concrete task | Enroll a beneficiary on a DERMALOG SVT 5008 tablet |
   | Reference | Look up exact facts | MIS REST API, payroll status codes, NFIQ thresholds |
   | Explanation | Understand architecture, tradeoffs, trust model | How 1:N AFIS deduplication works in the registration flow |
   | Design doc / proposal | Decide on a change | Migrating SNSOP from SQL Server 2019 to 2025 |
   | Proposal technical section | Score KIT against an RFP's criteria | Methodology and work plan for a QCBS bid |

3. **Map the reader journey.** Common path first: outcome, prerequisites, shortest correct path. Put alternatives, advanced options, and audit detail after the happy path, unless safety requires them earlier.

4. **Ground every claim.** Read the code, config, tests, schemas, contracts, or the KIT fact base (Appendix A) before writing. Remove what you cannot verify, or mark it (Part 4).

5. **Write the first pass.** Short paragraphs, semantic Markdown, tables for structured data.

6. **Review as the reader.** Can they start from this page, tell whether it applies to them, run the steps, recognize success, and recover from expected errors without reading source code?

7. **Review as an AI retrieval target.** If one section is quoted alone, does it carry enough context? Replace "this", "it", and "the above" with explicit names.

8. **Run the checks** in Part 7 and report as described in Part 8.

## Part 3: Page patterns

### README

1. One-paragraph definition: what it is, who uses it, what problem it solves.
2. "When to use it" and "When not to use it" when the boundaries are sharp.
3. Shortest working example before deep explanation.
4. Prerequisites before commands (JDK version, database, SDK licence, device drivers).
5. Trust, security, data, or operational model after the concrete flow.
6. Configuration contracts in tables.
7. Deployment options in separate sections, each with decision criteria (cloud, government data centre, on-premises).
8. End with tests, verification, troubleshooting, or limitations.

### Reference

- Minimal prose.
- Stable tables with exact accepted values, defaults, required/optional status, validation rules, side effects, and an example.
- Constraints in tables, never buried in paragraphs.

### Verification and security docs

- Separate trust inputs, threat boundaries, assumptions, and non-goals.
- Name the exact artifacts to compare and the command that extracts each value.
- Distinguish signed evidence from corroborating logs.
- Biometric data: state where templates and images are stored, retention, who can run 1:N searches, and which standard governs the format (WSQ, ISO/IEC 19794-6, ANSI INCITS 379-2004).

### Device and SDK integration docs

For any KIT hardware/SDK pairing (DERMALOG, HID Crossmatch, Morpho, Neurotechnology):

- Device model and firmware or SDK version, with the date verified.
- Capture standard and quality metric (for example NFIQ 2.0 threshold) and what happens below it.
- Offline behavior: what the field app stores, how it syncs, how conflicts resolve.
- Licence constraints (per-device, per-server, matching capacity).
- Failure modes with operator recovery steps.

### Design doc, RFC, spec, or migration plan

A design doc is a proposal made discussable: conclusion first, every non-trivial choice in a Why & What box, costs named next to benefits, and fact separated from proposal.

```markdown
# Title: what the document does

**Subtitle pinning the scope in one sentence**

|                |                                            |
| -------------- | ------------------------------------------ |
| **Status**     | Draft / Request for comments               |
| **Owner**      | [team or role]                             |
| **Scope**      | [explicit, including what falls outside]   |
| **Related**    | [links to sibling documents]               |
| **Audience**   | [who must read this]                       |

---

## 1. Summary
[The conclusion immediately. Not the occasion, not the method.]

## 2. Context and grounding facts
## 3. Analysis, one subsection per question
## n. Open questions
## n+1. Benefits and costs
## n+2. Residual risks and what not to do
[Only when the design hands work to other teams.]

---

*Closing line: which parts are fact, which are proposal, and where input is wanted.*
```

Structure rules:

- Number chapters and cite them as `ch. 3.2`.
- State goals and non-goals. The non-goals section names what stays unchanged.
- Define ambiguous terms before using them ("eligible household", "verified payment", "duplicate").
- Add a grounding section: a fact/source table checked against a named commit, contract, or report. Separate verified facts from what will be built.
- Put config examples, glossaries, and inventories in lettered appendices (Appendix A, B).
- Mark unfinished parts with `**[DRAFT - input wanted]**` instead of omitting them.
- Give every open question an owner: a name, a role, or "to be filled by".
- No line budget, but cut repetition. Past roughly 800 lines, split and link.

Tone:

- The document stays a proposal: "we propose", not "this becomes the way of working".
- End the benefits chapter with the price: what gets harder, what people must unlearn, which freedom disappears.
- No superlatives or promise language. Use concrete figures.
- If the expected outcome is negative, say so up front.

### The Why & What box

Every non-trivial choice gets one. Readers react to the box, not to the conclusion.

```markdown
> **Why & What - [the choice in four words]**
>
> **What:** [the choice, one sentence, no justification]
>
> **Why:** [the reasoning. Also name what the choice does NOT solve.]
>
> **Alternatives considered:**
> - *[Alternative]:* [its strongest argument, and why it still lost]
>
> **Fallback:** [what survives if this does not work]
```

- State each alternative's strongest argument. Anything weaker is a strawman.
- Name what the choice does not solve.
- Skip the box for choices nobody would contest.
- Only list alternatives a reader would actually consider. Several short rejections in a row mean the box is padded.

### RFP / QCBS technical proposal sections

Procurement evaluators score against published criteria. Write for the evaluator.

1. Mirror the RFP's section numbering and headings so each criterion is easy to find.
2. Open each section with a compliance statement: which ToR clauses it answers.
3. Add a compliance matrix (ToR clause, KIT response, proposal section, evidence).
4. Map methodology to KIT's five-stage lifecycle (Appendix A.4), adapted to the ToR's deliverables and milestones.
5. Cite past performance only with its verification posture (Appendix A.5). Prefer independently verified projects as lead references.
6. Name staff by role and relevant experience. Do not inflate titles or years beyond what records support.
7. Put assumptions, dependencies on the client, and exclusions in their own section.
8. Use Why & What boxes for contestable architecture choices (for example, Kotlin Multiplatform over native Android, or on-premises AFIS over cloud matching).

## Part 4: Truth rules

These rules override persuasion, deadlines, and requests to make content "punchier".

- Never invent behavior, names, guarantees, performance numbers, certifications, client names, contract values, or security properties.
- When the user supplies a fact without a source, keep it and mark it `**[source wanted: what is needed]**`. Never invent a citation. Never silently drop the fact.
- When a source contradicts another, show both and name each source. Do not pick one silently.
- Label each KIT project claim with its verification posture from Appendix A.5 when the audience is external (evaluators, donors, clients).
- Self-disclosed claims (from KIT's own website) are stated as "KIT reports" or "KIT states", not as independent fact.
- Volatile facts (headcount, beneficiary counts, versions, prices) carry an "as of" date.
- Remove outdated or misleading content rather than preserving it with caveats.
- Examples must not contain secrets, real beneficiary data, real national ID numbers, or production credentials. Use clearly fictional values.

## Part 5: Editing rules

- Prefer one strong page over many shallow fragments. Split when audiences or content types conflict.
- Put advanced options after the recommended path.
- Avoid colloquialisms, clever headings, and vague cross-references.
- Add screenshots or diagrams only when text cannot explain the workflow. Give them alt text and expect maintenance.
- Keep warnings specific: condition plus consequence.

## Part 6: Quality rubric

Score each dimension 0 to 2. Publishable: no zeroes and at least 16/20. Target: 18/20 or higher.

| Dimension | 0 | 1 | 2 |
| --- | --- | --- | --- |
| Audience fit | Audience unclear or mixed | Audience can be inferred | Primary reader and goal are explicit |
| Task success | Reader cannot complete the task or decision | Works with outside context | Complete, ordered, success is recognizable |
| Content type discipline | Types muddled | Mostly one type with digressions | Structure matches the reader's goal |
| Accuracy | Claims unverified or stale | Mostly accurate with gaps | Grounded in source truth, postures labelled |
| Structure | Dense, hard to scan | Usable but uneven | Headings, lists, tables, and links form a clear map |
| Examples | Missing or non-runnable | Useful but incomplete | Complete, realistic, easy to adapt |
| Terminology | Inconsistent or undefined | Minor inconsistency | Defined and used consistently |
| AI retrievability | Sections depend on hidden context | Some sections stand alone | Sections are self-contained and explicit |
| Maintenance | Over-specifies volatile details | Some risk | Evergreen where possible, dated where volatile |
| Style | Wordy, passive, product-centric | Clear with rough spots | Concise, active, reader-centered |

## Part 7: Completeness check

Before handing a spec, plan, or proposal to a reviewer or executor, check for the five vagueness defects:

1. **Unresolved placeholders:** a literal TBD, TODO, "fill in later", or an incomplete sentence. A marked `**[DRAFT - input wanted]**` block is deliberate; an unmarked gap is a defect.
2. **Missing acceptance criteria:** a requirement with no concrete, independently testable success condition.
3. **Undefined references:** a type, endpoint, component, table, or device mentioned but defined nowhere.
4. **No verifiable output:** a task that produces nothing a reviewer could inspect (no file path, command, report, or observable behavior).
5. **What without how:** an outcome with no implementable direction ("handle errors appropriately" with no definition of appropriate).

For execution plans, give each task: goal, exact files or components, the change, tests with concrete scenarios, and the verify command. Explain confusing leftovers (an odd directory name, a legacy alias).

Also confirm:

- No em dashes, no marketing words, no not-only/but-also pairs.
- Every KIT project claim carries the right verification posture.
- Every `[source wanted]` and `[DRAFT - input wanted]` marker is listed in the final report.

## Part 8: Final report

After writing or reviewing, report:

- Primary audience and content type used.
- Main structural changes (for rewrites).
- Sources, files, or commands used to verify accuracy.
- Rubric score, with any dimension below 2 explained.
- Remaining risks: commands not run, missing facts, open `[source wanted]` markers, deferred sections.

---

## Appendix A: KIT fact base

Use these facts for company, capability, and project claims. Source basis and conflicts are noted. Re-verify volatile items before external use.

### A.1 Corporate identity

| Attribute | Value | Source basis / notes |
| --- | --- | --- |
| Legal name | Karooth IT (BD) Limited | Website, BDJobs, BIAM portal, e-GP |
| Trade names | KIT, KaroothIT, Karooth IT BD Ltd. | Same |
| Type | Private limited technology firm, Dhaka, Bangladesh | Website |
| Leadership | Faisal Abdul Kadir, Chairman & Chief Architect | Website. Recorded as MIS Specialist (Maxwell Stamp Limited) in 2020 to 2024 SSPS records on socialprotection.gov.bd |
| Primary office | Flat-4/A, House-196, Road-02, Avenue-03, Mirpur DOHS, Dhaka-1216 | Website, BIAM portal |
| Other listed offices | Flat 4/C, House 10/C, Road 81, Gulshan-2, Dhaka-1212; directories also list Gulshan-1 and 289 Lane-4, Dhaka | Recruitment and B2B directories. Unreconciled |
| Founding | 2013 practice founded; 2019 incorporation; 2023 on recruitment directories | Website vs. BDJobs metadata. Conflict: state the source for each year |
| Workforce | 43+ specialists (KIT disclosure); 11 to 50 tier in most directories; one lists 51 to 200 | Website vs. directories. Date any figure used |
| Track record | 21+ projects, 5+ countries, systems reaching 13M+ citizens | KIT self-disclosure. Say "KIT reports" |
| Contact | https://karoothitbd.com/, info@karoothitbd.com | Website |
| Operating principles | Reliability First, Security by Design, Purpose-Driven Engineering | Website |
| Certifications | ISO and BASIS membership not confirmed in public records | Mark `[source wanted]` if a document claims them |

### A.2 Service lines and stack

| Practice | Scope | Documented stack and standards |
| --- | --- | --- |
| Biometric identity systems | Multi-modal enrolment, 1:N deduplication (fingerprint, face, iris, voice, palmprint), AFIS, national ID, voter/civil registry, border and access control | Neurotechnology MegaMatcher/VeriEye, DERMALOG and Morpho SDKs; WSQ, NFIQ 1.0/2.0, ANSI INCITS 379-2004, ISO/IEC 19794-6 |
| Digital social protection | Targeting, biometric registration, public works attendance, payroll, mobile money disbursement, GRM, M&E | Kotlin Multiplatform / Jetpack Compose field apps, Java Spring Boot backend, biometric-verified payments |
| Enterprise MIS and ERP | Ministry, training institute, and NGO platforms | Spring Boot / Spring MVC, Django, SQL Server, PostgreSQL, MySQL, Elasticsearch, Apache POI, OpenPDF |
| Custom software | Web, mobile, desktop; offline-resilient field operations | TypeScript, React, Next.js, Angular, Kotlin, Ktor, Room, Retrofit, RabbitMQ, Kafka, Redis, WebSocket |
| AI and ML integration | Computer vision, video analytics, predictive analytics, workflow automation | Python, TensorFlow Lite, ML Kit, LLM API integrations |
| Security testing and audits | Vulnerability assessment, penetration testing, API hardening, compliance reviews | Spring Security, JWT, OAuth, OWASP Top 10, Docker, AWS, Azure, GCP, government data centres |

### A.3 Hardware and SDK partnerships

| Component | Manufacturer | KIT role | Key specs |
| --- | --- | --- | --- |
| VF1 All-in-One Scanner | DERMALOG | Authorized partner: supply, configuration, field integration | 4-4-2 tenprint and rolled capture, 500 dpi, FBI Appendix F, NFIQ 1.0/2.0, WSQ, liveness; ePassport/ID reader with RFID |
| SVT 5008 Biometric Tablet | DERMALOG | Supplied to South Sudan MAFS | Rugged mobile verification terminal. Trade manifest, 12 Sept 2024 |
| I Scan 3 | HID Crossmatch | Supplied and integrated | Dual-iris, 5 MP, 508 ppi, under 5 s capture, ANSI INCITS 379-2004, ISO/IEC 19794-6, IP54 |
| Patrol D10 | HID Crossmatch | Supplied and configured | Fingerprint scanner. No datasheet in reviewed records |
| MegaMatcher, VeriEye SDKs | Neurotechnology | Authorized partner; core AFIS deduplication | Large-scale ABIS, multi-biometric matching |
| Morpho devices | Morpho | Field integration (SNSOP) | Partner status not stated; say "integrated with" |

### A.4 Engagement models and delivery lifecycle

Engagement models:

- **Project-Based Delivery:** fixed scope, milestone-based contracts aligned with QCBS and formal tenders, ending in handover and operator training.
- **Dedicated Engineering Team:** embedded continuous capacity for iterative scope and knowledge retention.

Five-stage lifecycle:

1. Discovery and Requirements.
2. Architecture and Planning.
3. Agile Development with Milestone Checkpoints (working demos at each milestone).
4. Testing, Security, and Compliance Review (SQA, OWASP-aligned hardening, performance validation).
5. Documentation, Training, and Ongoing Support.

### A.5 Project portfolio and verification posture

| Project | Client | Verification posture | How to phrase it externally |
| --- | --- | --- | --- |
| SNSOP biometric MIS and mobile apps, South Sudan (World Bank P177663, AF P181549) | MAFS and MGCSW | Corroborated: World Bank reports (system scale, not vendor name), Sept 2024 trade manifest, KIT engineer records, client testimonial | "KIT delivered the biometric enrolment, AFIS deduplication, and MIS layer." KIT reports 155,000+ initial beneficiaries and 220 devices (120 + 100). Programme scale per World Bank ISR of 7 Aug 2026: 201,783 households, 1,412,481 beneficiaries, 20 counties. The USD 750,000 MIS enhancement contract (SS-MAFS-494501-CS-CDS) does not publicly name the awardee: do not claim it without a contract document |
| BIAM Foundation Training Management System, Bangladesh | BIAM Foundation, Ministry of Public Administration | Directly verified: tms.biam-coxsbazar.gov.bd credits KIT; e-GP QCBS Notice of Award, 9 Nov 2026, for maintenance, enhancement, upgradation, and support | State as fact with both sources |
| Online Grievance Redress System (GRS), Bangladesh | Cabinet Division | Partial: Deputy Secretary testimonial; GRS is a multi-phase, multi-vendor platform dating from 2011 to 2015 | "KIT contributed development and enhancement work to the national GRS." Do not claim KIT built GRS |
| Madrasa Information Management System (MIMS), Bangladesh | Directorate of Madrasah Education | Self-disclosed: portal is active (Dec 2024 DME circulars) but no vendor attribution found | "KIT reports delivering MIMS." Attach a completion certificate if available |
| Biometric voter and civil registration, Bhutan | Undisclosed | Self-disclosed only | "KIT reports a biometric registration engagement in Bhutan." Use only with a client certificate |
| Leadership legacy: Bangladesh NID, Police biometrics, smart driving licence, vehicle number plate recognition | Various GoB | Credited to Faisal Abdul Kadir's prior career on KIT's website; not KIT corporate projects | Present as the Chief Architect's individual experience, never as KIT contracts |

### A.6 Due diligence items buyers will request

Flag these in proposals as documents to attach or obtain:

- Certificate of incorporation (reconciles 2019 vs. 2023 dates).
- BASIS membership and any ISO certificates.
- Trade licence and documents covering Mirpur DOHS and Gulshan-2 offices.
- Audited financial statements.
- Signed client completion certificates, especially for MIMS and Bhutan.
- DERMALOG and Neurotechnology partner letters.

## Appendix B: Glossary

| Term | Definition |
| --- | --- |
| AFIS | Automated Fingerprint Identification System |
| ABIS | Automated Biometric Identification System (multi-modal) |
| 1:N deduplication | Comparing one new biometric record against all enrolled records to find duplicates |
| NFIQ | NIST Fingerprint Image Quality score |
| WSQ | Wavelet Scalar Quantization, a fingerprint image compression standard |
| GRM | Grievance Redress Mechanism |
| M&E | Monitoring and Evaluation |
| MIS | Management Information System |
| QCBS | Quality and Cost-Based Selection, a procurement method |
| e-GP | Bangladesh electronic Government Procurement system |
| SNSOP | Safety Net for Socioeconomic Opportunities Project (South Sudan) |
| MAFS | Ministry of Agriculture and Food Security (South Sudan) |
| MGCSW | Ministry of Gender, Child and Social Welfare (South Sudan) |
| TMS | Training Management System |
| ToR | Terms of Reference |
