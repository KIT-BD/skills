# KIT Skills

This repository holds the Claude skills used at Karooth IT (BD) Limited (KIT). A skill is a set of instructions that Claude loads when a task matches the skill's description. Each skill here captures one KIT working standard, such as how to write technical documentation, so that Claude produces work that follows the same rules for every engineer and every project.

## Available skills

| Skill | File | Use it for |
| --- | --- | --- |
| `kit-technical-docs-writer` | [`kit-technical-docs-writer.md`](kit-technical-docs-writer.md) | READMEs, guides, API and reference docs, design docs, RFCs, RFP/QCBS technical proposals, and capability statements for KIT |

## Repository layout

Every skill is one Markdown file at the repository root. The file name matches the `name` field in the file's frontmatter.

```text
skills/
├── README.md                        # This file
└── kit-technical-docs-writer.md     # One skill per file
```

> **Important:** Claude does not read these files in place. Claude needs each skill in its own folder, in a file named `SKILL.md`. The install steps below make that folder for you.

## Install skills

### Claude Code

Clone the repository, then install every skill for your user account:

```bash
git clone https://github.com/KIT-BD/skills.git
cd skills

for f in *.md; do
  [ "$f" = "README.md" ] && continue
  n="${f%.md}"
  mkdir -p ~/.claude/skills/"$n"
  cp "$f" ~/.claude/skills/"$n"/SKILL.md
done
```

To install one skill only:

```bash
n=kit-technical-docs-writer
mkdir -p ~/.claude/skills/$n && cp $n.md ~/.claude/skills/$n/SKILL.md
```

To share a skill with everyone working in one project, replace `~/.claude/skills` with `.claude/skills` inside that project's repository and commit the result.

Start a new Claude Code session. Claude lists the installed skills and loads one when a task matches its description.

To update, run `git pull` and repeat the install command. It overwrites the old copies.

### Claude apps (web, desktop, mobile)

Build a zip for each skill, then upload it:

```bash
n=kit-technical-docs-writer
mkdir -p build/$n && cp $n.md build/$n/SKILL.md
(cd build && zip -r $n.zip $n)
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

1. Create a file at the repository root with a lowercase, hyphenated name, for example `kit-code-review.md`.
2. Start the file with this frontmatter. The `name` must match the file name without `.md`:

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
   - Keep the file under about 500 lines.
   - Keep the skill in one file. This layout has no place for supporting files, scripts, or a per-skill README, so put notes for people in a short section at the end of the skill file.
   - Do not include secrets, credentials, real beneficiary data, or personal data.
4. Add a row for the skill to the [Available skills](#available-skills) table.
5. Test the skill: install it with the commands above, run three or more realistic requests, and confirm that Claude loads it and follows it.
6. Open a pull request. Describe what the skill does and include one example request with its result.

## Update an existing skill

- Change the skill file and describe the change in the pull request.
- Keep the file name and the `name` field stable. Renaming a skill breaks existing installs.
- When a skill contains company facts (for example the KIT fact base in `kit-technical-docs-writer.md`), give each figure that changes over time an "as of" date, and remove facts that are no longer true.

## Naming conventions

| Item | Convention | Example |
| --- | --- | --- |
| Skill file | `<name>.md` at the root, lowercase, hyphenated | `kit-technical-docs-writer.md` |
| `name` field | Same as the file name without `.md` | `kit-technical-docs-writer` |
| Prefix | `kit-` for KIT-specific skills | `kit-code-review` |
| Reserved file | `README.md` is the only non-skill file at the root | |

## When to move to folders

Switch to one folder per skill (`<name>/SKILL.md`) when a skill needs supporting files such as reference documents, templates, or scripts. Claude Code and the Claude apps use that layout natively, so the install becomes a plain copy.

## License

**[source wanted: license]** No license file exists yet. Until one is added, treat the contents as internal to KIT.
