---
name: snsop-fix
description: Find and fix a bug in an SNSOP portal (master, beneficiary, payment, GRM or document management). Use for any error, regression, wrong data, stale or blank screen, failed API call, login or redirect problem, "access denied" page, or missing menu in these Angular apps.
---

# Fix a bug in an SNSOP portal

1. **Pick the app.** The URL path or dev port says which one: `/v2/` 4010 master, `/v2/beneficiary` 4020, `/v2/payment` 4030, `/v2/grm` 4040, `/v2/dms` 8086. Read that repo's `CLAUDE.md`. Run `git status` first and leave the user's uncommitted work alone.
2. **Find the code.** Route in `app.routes.ts` → page component → template → service → API call. Run `git log --oneline -10 -- <file>`: recent fixes often explain odd-looking code.
3. **Name the cause before editing.** State the exact line and the input or state that breaks it. If the evidence is missing (the API response, the role, the steps), ask for it rather than guess. If the API itself returns wrong data, say so; don't paper over it in the UI.
4. **Make the smallest fix at the cause.** Match the style of the file. No refactoring, renaming or reformatting around it: several pages are 1,000 to 2,400 lines and have few tests.
5. **Look for the same bug elsewhere.** Pages are often copied (list and view-list, GBV and non-GBV, pending and approved, wages LIPW and DIS), and so are files between portals. Search for the faulty line. Fix copies in the same app when they clearly share the cause; for other portals use `snsop-cross-portal`.
6. **Add a spec** that fails without the fix, when the logic can be reached with a few mocks.
7. **Run `snsop-verify`**, then report the cause, the fix, what was checked and what was not.

## Usual suspects

| Symptom | Check first |
|---|---|
| Data arrives but the screen doesn't update | The app is **zoneless**. After an `await`, `.then`, `setTimeout`, `subscribe` or third-party callback, a plain field needs `cdr.markForCheck()`; a signal needs nothing. Check the error path too |
| Spinner never stops | `isLoading = false` is missing from `finally` / `finalize` |
| `ViewDestroyedError` after leaving a page | `cdr.detectChanges()` ran after the component was destroyed. Use `markForCheck()` |
| "Unauthorized" page for a valid user | Route guard: the role's menu `url` doesn't match the route, or a detail route is missing from `dynamicRoutePrefixes` |
| Menu item missing | The header compares the menu **name** with the header `label`, exactly. Menus are cached in `sessionStorage` as `menus_<roleId>`, so sign in again after changing them |
| Sent to sign-in, or a sign-in loop | `auth-session.ts`, `session-expiry-watcher.ts`, the 401 interceptor. The `mis_ta` cookie is shared by all five apps |
| Works locally, broken on QA or prod | Absolute `/assets` path (apps live under `/v2/...`), environment key missing from one file, or a hard-coded `localhost` |
| Upload fails silently | `POST_FORM` uses raw `fetch` in master, beneficiary and GRM: HTTP errors don't throw. Check the returned body |
| Wrong rows after a search or page change | Page not reset to 0 on a new search (pages are 0-based), or a slow earlier response arriving last |
| Filter by `0`, `false` or "Male" ignored | `value \|\| null` drops zero. Use `??` |
| Date off by one day | `toISOString()` on a local date. Format the local year, month and day |
| Place names blank | Geo data not loaded: `await geo.load()` first |
