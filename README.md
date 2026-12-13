# KIT Skills

This repository holds the Claude skills used at Karooth IT (BD) Limited (KIT). A skill is a set of instructions that Claude loads when a task matches the skill's description. Each skill here captures one KIT working standard, such as how to write technical documentation, so that Claude produces work that follows the same rules for every engineer and every project.

## Available skills

### KIT standards

| Skill | Use it for |
| --- | --- |
| [`kit-technical-docs-writer`](kit-technical-docs-writer/SKILL.md) | READMEs, guides, API and reference docs, design docs, RFCs, RFP/QCBS technical proposals, and capability statements for KIT |

### SNSOP frontend

For the five SNSOP Angular portals: master, beneficiary, payment, GRM, and document management.

| Skill | Use it for |
| --- | --- |
| [`snsop-fix`](snsop-fix/SKILL.md) | Finding and fixing a bug or regression in one portal |
| [`snsop-feature`](snsop-feature/SKILL.md) | Adding a page, form, report, export, or API call |
| [`snsop-cross-portal`](snsop-cross-portal/SKILL.md) | Changing code or behavior that is copied between portals, such as sign-in or the geo selector |
| [`snsop-verify`](snsop-verify/SKILL.md) | Type-checking, running related specs, and building before a change is called done |

These four skills refer to each other, so install them together. They expect the `CLAUDE.md` file in each portal repository. `snsop-verify` also needs Node 24, Chrome, and installed npm dependencies.

## Repository layout

Every skill is one folder at the repository root. The folder name matches the `name` field in the frontmatter of its `SKILL.md`.

```text
skills/
├── README.md                     # This file
├── kit-technical-docs-writer/
│   └── SKILL.md
├── snsop-cross-portal/
│   ├── SKILL.md                  # Instructions, loaded when the skill is used
│   └── scripts/                  # Scripts that Claude runs
├── snsop-feature/
│   ├── SKILL.md
│   └── references/               # Detail that Claude reads only when needed
├── snsop-fix/
│   └── SKILL.md
└── snsop-verify/
    ├── SKILL.md
    └── scripts/
```

Claude Code and the Claude apps use this layout natively, so installing a skill is a plain copy of its folder.

## Install skills

### Claude Code

Clone the repository, then install every skill for your user account:

```bash
git clone https://github.com/KIT-BD/skills.git
cd skills

mkdir -p ~/.claude/skills
for f in */SKILL.md; do
  n="${f%/SKILL.md}"
  rm -rf ~/.claude/skills/"$n"
  cp -R "$n" ~/.claude/skills/
done
```

To install one skill only:

```bash
n=kit-technical-docs-writer
mkdir -p ~/.claude/skills && cp -R $n ~/.claude/skills/
```

To share a skill with everyone working in one project, replace `~/.claude/skills` with `.claude/skills` inside that project's repository and commit the result.

Start a new Claude Code session. Claude lists the installed skills and loads one when a task matches its description.

To update, run `git pull` and repeat the first install command. It replaces the old copies.

### Claude apps (web, desktop, mobile)

Build a zip for each skill, then upload it:

```bash
n=kit-technical-docs-writer
mkdir -p build && zip -r build/$n.zip $n
```

Upload `build/kit-technical-docs-writer.zip` in Claude's skills settings. Your organization must allow custom skills.

### Claude API

Package the skill the same way as for the Claude apps, then upload the zip through the Skills API. See the [Claude API documentation](https://docs.claude.com) for the current endpoints.

## Use a skill

You do not need to call a skill by name. Describe the task, and Claude loads the skill whose description matches:

```text
Write the methodology section for the attached ToR. The audience is the
World Bank evaluation committee.
```

To force a specific skill, name it in the request ("Use the kit-technical-docs-writer skill to ...") or, in Claude Code, run it as a slash command (`/kit-technical-docs-writer`).

## Add a new skill

1. Create a folder at the repository root with a lowercase, hyphenated name, for example `kit-code-review/`.
2. Create `SKILL.md` in it, starting with this frontmatter. The `name` must match the folder name:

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
   - Put the most common path first and edge cases after it.
   - Keep `SKILL.md` under about 500 lines. Move long examples and detail to `references/`, link each file directly from `SKILL.md`, and say when to read it.
   - Put repeatable checks in `scripts/`. Make them executable, and call them through `${CLAUDE_SKILL_DIR}` so they work wherever the skill is installed.
   - Do not add a per-skill README. Put notes for people in a short section at the end of `SKILL.md`.
   - Do not include secrets, credentials, real beneficiary data, or personal data. This includes scripts, examples, and reference files.
4. Add a row for the skill to the [Available skills](#available-skills) tables.
5. Test the skill: install it with the commands above, run three or more realistic requests, and confirm that Claude loads it and follows it.
6. Open a pull request. Describe what the skill does and include one example request with its result.

## Update an existing skill

- Change the files in the skill's folder and describe the change in the pull request.
- Keep the folder name and the `name` field stable. Renaming a skill breaks existing installs.
- When a skill contains company facts (for example the KIT fact base in `kit-technical-docs-writer`), give each figure that changes over time an "as of" date, and remove facts that are no longer true.
- The `snsop-*` skills are maintained in `.claude/skills/` of the SNSOP frontend workspace. Change them there first, then copy the changed folder here, so the two copies do not drift apart.

## Naming conventions

| Item | Convention | Example |
| --- | --- | --- |
| Skill folder | Lowercase, hyphenated, at the repository root | `kit-technical-docs-writer/` |
| `name` field | Same as the folder name | `kit-technical-docs-writer` |
| Prefix | `kit-` for KIT-wide skills, the project name for project skills | `kit-code-review`, `snsop-fix` |
| Supporting files | `references/` for documents, `scripts/` for executables | `snsop-verify/scripts/verify.sh` |

## License

**[source wanted: license]** No license file exists yet. Until one is added, treat the contents as internal to KIT.
