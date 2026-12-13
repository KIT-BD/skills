---
name: snsop-verify
description: Check SNSOP portal changes before calling them done. Type-checks code and templates, runs the specs next to the changed files and does a production build on Node 24. Use after every code change in an SNSOP Angular app, and when asked to test, build, check or verify one.
---

# Verify an SNSOP change

From the app's repo, or from the folder that holds all five:

```bash
bash "${CLAUDE_SKILL_DIR}/scripts/verify.sh"            # types, related specs, production build (~30 s)
bash "${CLAUDE_SKILL_DIR}/scripts/verify.sh" --quick    # types and templates only (~5 s), while iterating
bash "${CLAUDE_SKILL_DIR}/scripts/verify.sh" <app-dir>  # a given app, even with no uncommitted changes
```

The script finds Node 24 and Chrome itself. Work is done when it prints `RESULT: all checks passed`.

## When specs fail

Most generated "should create" specs were already broken before your change, so read the cause first:

| Message | Cause | Do |
|---|---|---|
| `NG0908 ... requires Zone.js` | Old spec without the zoneless provider | Add `provideZonelessChangeDetection()` to `providers` |
| `NG0201: No provider found` | Missing mock or provider | Provide it, following the app's example spec in `CLAUDE.md` |
| DMS: `dashboard.ts is not a module` | Orphaned `dashboard.spec.ts` stops every DMS spec compiling | Already broken: report it |
| `DISCONNECTED` | The full payment suite drops the browser | Run the specs you need with `--include` |
| A failed `Expected ...` | Possibly a real regression | Fix the code, not the expectation |

Repair the old spec of a file you changed when that takes a provider and a few mocks. If it needs far more, leave it and tell the user it was failing before. To prove that, run the same spec in a clean `git worktree`, not by stashing the user's work.

Never delete, skip or weaken a spec to get a pass, and never raise a build budget.

## What this does not prove

It cannot show that a page looks or behaves right. For UI changes, also open the page if you can, or list for the user what to click. `npm run dev` talks to the **shared dev backend**: look around freely, but ask before submitting, approving, uploading or deleting anything there.

Report what ran and what it printed, including anything skipped.
