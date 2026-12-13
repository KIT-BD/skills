---
name: snsop-feature
description: Add or extend a feature in an SNSOP portal, such as a page, route, menu item, list, form, dialog, report, export, upload or API call, in the master, beneficiary, payment, GRM or document management Angular apps. Use before writing new UI or API code in these repos.
---

# Add a feature to an SNSOP portal

1. **Read the repo's `CLAUDE.md`**, then the closest existing page of the same kind. Copy its structure, wording and components so the new page looks native.
2. **Settle the API contract.** Method, path, request, response, and how the backend reports failure. Look for it in the backend source (`../../backend/` when checked out), `docs/api-reference.md`, or an existing call to the same endpoint. If it can't be found, ask. Never invent an endpoint or field.
3. **Build it** from [references/page-patterns.md](references/page-patterns.md): compiled examples of a list page, a save action and a spec. The document management UI differs: follow its own pages and `CLAUDE.md`.
4. **Connect the page** (checklist below).
5. **Write a spec** for the logic that matters: request body, paging, validation, error path.
6. **Run `snsop-verify`**, then report what was built, what was checked, and what the backend team must do.

## Connecting a new page

A page missing any of these works for the developer and fails for users:

- [ ] Route in `app.routes.ts` (master: the area's `*.routes.ts`), above the `**` route, using `loadComponent`.
- [ ] `canActivate: [routeGuard]` on the route.
- [ ] Menu item in `layout/header/header.ts`.
- [ ] **Backend menu record** granted to the right roles. Its `name` must equal the header `label` exactly, and its `url` must equal the route, or users get no menu item or an "Unauthorized" page. You can't create this: tell the user the exact name and url.
- [ ] Detail route such as `/thing/details/:id`: a menu record containing `:id`, or a prefix in `dynamicRoutePrefixes` in `route.guard.ts`. A prefix opens the route to **every** signed-in role, so say so when adding one.
- [ ] New setting: added to **every** file in `src/environments/`.

Hiding a button or guarding a route is not security. If an action must be restricted, confirm the backend enforces it.

## Rules

- **Zoneless:** new components hold state in signals. In an existing component, follow its style and call `cdr.markForCheck()` after async work.
- Call the backend through `ApiService` (`HttpClient` services in document management), never `fetch` or a new axios instance: you would lose the token and sign-in handling.
- Reuse what exists: `<geo-selector>` for state/county/payam/boma, `GeoLookupService`, `LookupService`, `PaymentCycleService`, `Loader`, and the app's Enter-to-search directive.
- PrimeNG 20 names: `Select`, `DatePicker`, `Tabs`, `Popover`; not `Dropdown`, `Calendar`, `TabView`, `OverlayPanel`.
- Type requests and responses with interfaces. No new `any`.
- Disable the submit button while a request runs: a double click must not create a second payment or record.
- Ask for confirmation before approve, reject, delete or pay.
- No beneficiary, biometric, payment or grievance data in `console`, URLs, specs or storage.
- Ask before adding a dependency.
