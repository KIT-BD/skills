# KIT Skills

This repository holds the Claude skills used at Karooth IT (BD) Limited (KIT). A skill is a folder of instructions that Claude loads when a task matches the skill's description. Each skill here captures one KIT working standard, such as how to write technical documentation, so that Claude produces work that follows the same rules for every engineer and every project.

## Available skills

| Skill | Use it for |
| --- | --- |
| [`kit-technical-docs-writer`](kit-technical-docs-writer/) | READMEs, guides, API and reference docs, design docs, RFCs, RFP/QCBS technical proposals, and capability statements for KIT |

## Repository layout

Each skill lives in its own folder. The folder name matches the `name` field in the skill's `SKILL.md`.

```text
skills/
├── README.md                         # This file
└── kit-technical-docs-writer/
    ├── SKILL.md                      # Required: the instructions Claude reads
    ├── README.md                     # Optional: notes for people
    ├── references/                   # Optional: longer material SKILL.md links to
    └── scripts/                      # Optional: helper scripts the skill runs
```

Claude reads only `SKILL.md` automatically. Put anything Claude needs to follow in `SKILL.md` or link to it from there.

## Install a skill

### Claude Code

Copy the skill folder into a skills directory:

```bash
git clone https://github.com/KIT-BD/skills.git

# For yourself, in every project:
mkdir -p ~/.claude/skills
cp -r skills/kit-technical-docs-writer ~/.claude/skills/

# For one project, shared with the team through that project's repository:
mkdir -p .claude/skills
cp -r skills/kit-technical-docs-writer .claude/skills/
```

Start a new Claude Code session. Claude lists the skill and loads it when a task matches its description.

### Claude apps (web, desktop, mobile)

1. Zip the skill folder so that the folder is at the top of the archive:

   ```bash
   cd skills
   zip -r kit-technical-docs-writer.zip kit-technical-docs-writer
   ```

2. Upload the zip in Claude's skills settings. Your organization must allow custom skills.

### Claude API

Upload the zipped folder through the Skills API and attach it to your requests. See the [Claude API documentation](https://docs.claude.com) for the current endpoints.

## Use a skill

You do not need to call a skill by name. Describe the task, and Claude loads the skill whose description matches:

```text
Write the methodology section for the attached ToR. The audience is the
World Bank evaluation committee.
```

To force a specific skill, name it in the request ("Use the kit-technical-docs-writer skill to ...") or, in Claude Code, run it as a slash command (`/kit-technical-docs-writer`).

## Add a new skill

1. Create a folder with a lowercase, hyphenated name, for example `kit-code-review`.
2. Add a `SKILL.md` that starts with this frontmatter:

   ```markdown
   ---
   name: kit-code-review
   description: Review Java Spring Boot and Kotlin Multiplatform pull requests against KIT's coding standards. Use when asked to review a PR, diff, or code change.
   ---

   # KIT Code Review

   [Instructions for Claude]
   ```

3. Write the body. Keep these rules:
   - The `description` decides when Claude uses the skill. Say what the skill does and name the requests that should trigger it. Keep it under about 200 characters.
   - Write instructions as direct commands to Claude.
   - Put the most common path first, and edge cases after it.
   - Keep `SKILL.md` under about 500 lines. Move long reference material into `references/` and link to it.
   - Do not include secrets, credentials, real beneficiary data, or personal data.
4. Add a row for the skill to the [Available skills](#available-skills) table.
5. Test the skill: install it locally, run three or more realistic requests, and confirm that Claude loads it and follows it.
6. Open a pull request. Describe what the skill does and include one example request with its result.

## Update an existing skill

- Change `SKILL.md` and describe the change in the pull request.
- Keep the `name` field stable. Renaming a skill breaks existing installs.
- When a skill contains company facts (for example the KIT fact base in `kit-technical-docs-writer`), add an "as of" date to each figure that changes over time, and remove facts that are no longer true.

## Naming conventions

| Item | Convention | Example |
| --- | --- | --- |
| Folder and `name` field | Lowercase, hyphenated, `kit-` prefix for KIT-specific skills | `kit-technical-docs-writer` |
| Main file | Always `SKILL.md` | `SKILL.md` |
| Supporting files | Lowercase, hyphenated | `references/proposal-checklist.md` |

## License

**[source wanted: license]** No license file exists yet. Until one is added, treat the contents as internal to KIT.
