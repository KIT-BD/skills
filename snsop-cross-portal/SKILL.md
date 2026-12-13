---
name: snsop-cross-portal
description: Make a change that affects more than one SNSOP portal. Use when editing files copied between the portals (geo-selector, geo-lookup, payment-cycle, auth-session, session-expiry-watcher, it-support, permission service, loader), or when changing sign-in, the mis_ta cookie, returnUrl redirects, portal links, environment keys or the top header menu.
---

# Change something shared by the SNSOP portals

The portals are five separate apps in five git repos. There is no shared library or module federation: common code is **copied**, and the apps meet only through URLs, one cookie and browser storage on the same origin. A change to one copy is not finished until the others are dealt with.

## Steps

1. See which copies exist and whether they match now:
   ```bash
   bash "${CLAUDE_SKILL_DIR}/scripts/shared-drift.sh"
   ```
   If the other repos aren't checked out beside this one, make the change here and list the repos that still need it.
2. Run `git status` and `git branch --show-current` in every repo you will touch. They may be on different branches or hold unfinished work. Don't switch branches without asking.
3. Make and verify the change in one portal, then apply the same change to each copy. Master keeps services in `src/services/` instead of `src/app/services/`, so only its import depth differs.
4. Run the drift script again, then `snsop-verify` for each changed app.
5. Report per repo: changed or not, branch, result. Each repo is committed and deployed separately, so give a safe order when old and new versions will run side by side.

## Contracts between the apps

| Contract | Rule |
|---|---|
| `mis_ta` cookie | Holds the SNSOP token; master sets it after Microsoft sign-in. Path `/`, current host, `Secure`, `SameSite=Lax`. Deleting it in one app signs the user out of all five |
| `returnUrl` | On expiry a portal opens master's `/#/landing?returnUrl=<absolute URL>`. Master accepts only configured portal origins; keep that check, it prevents open redirects |
| `menus_<roleId>` | Role menus cached in `sessionStorage`; the guard and header read it |
| `snsop.payment-cycles.v1:<api>` | Shared `localStorage` cache. Same key and shape in every portal. If the shape changes, change the version in the key everywhere |
| `environment.portals` | Every app has its own copy of the portal links, in every environment file |

Master's and document management's `auth-session.ts` and `session-expiry-watcher.ts` are intentionally different from the other three. Carry over the behaviour, not the file.

Environment keys differ by app: `cookie_name` (DMS: `cookieName`), `authBackend` (payment: `authApi`), `UnderConstruction` (payment and GRM: `underConstruction`). Check the target's environment files before pasting code.
