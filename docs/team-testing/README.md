# Team Testing & Documentation Deliverables

This folder maps the expected evidence and Markdown deliverables for the four-person balanced contribution plan.

## Rules

- Keep the existing application behavior and `main` branch stable.
- Each member works on a separate branch and opens a pull request for their assigned issue.
- Screenshots must be captured from actual app runs, test output, or diagrams created by the contributor. Never fabricate passing results.
- Each report must state environment, steps, expected result, actual result, status (PASS/FAIL/BLOCKED), and evidence filename.
- Do not include credentials, tokens, personal data, or secrets in screenshots.
- Review existing tests before adding new ones. Add only meaningful missing coverage.
- The two commits per member are a minimum contribution target, not a reason to split one change artificially.

## Deliverable map

| Issue | Focus | Markdown deliverable | Suggested evidence folder |
|---|---|---|---|
| #1 | Core regression testing | `docs/testing/REGRESSION_TEST_REPORT.md` | `docs/testing/evidence/regression/` |
| #2 | Architecture and data flow | `docs/guides/ARCHITECTURE_GUIDE.md` | `docs/guides/evidence/architecture/` |
| #3 | Nutrition test coverage | `docs/testing/NUTRITION_TEST_REPORT.md` | `docs/testing/evidence/nutrition/` |
| #4 | Nutrition user guide | `docs/guides/NUTRITION_USER_GUIDE.md` | `docs/guides/evidence/nutrition/` |
| #5 | Activity test coverage | `docs/testing/ACTIVITY_TEST_REPORT.md` | `docs/testing/evidence/activity/` |
| #6 | Activity user guide | `docs/guides/ACTIVITY_USER_GUIDE.md` | `docs/guides/evidence/activity/` |
| #7 | Offline synchronization tests | `docs/testing/OFFLINE_SYNC_TEST_REPORT.md` | `docs/testing/evidence/offline-sync/` |
| #8 | Offline-first technical guide | `docs/guides/OFFLINE_SYNC_GUIDE.md` | `docs/guides/evidence/offline-sync/` |

## Suggested report structure

Each test report should include:

1. Scope and date.
2. Device, OS, Flutter version, and relevant test environment.
3. Test cases with ID, preconditions, steps, expected result, actual result, status.
4. Command(s) executed and concise real output.
5. Screenshots linked with relative Markdown paths and captions.
6. Known issues, limitations, and follow-up work.

Each user/technical guide should include its audience, prerequisites, numbered steps or architecture explanation, screenshots/diagrams, and links to relevant source files.

## Screenshot naming

Use descriptive names, for example:

- `TC-REG-01-login-success.png`
- `TC-NUT-03-calorie-total.png`
- `TC-ACT-02-session-timer.png`
- `TC-SYNC-04-online-retry.png`

Only add a screenshot after capturing it. Do not create placeholder images or claim a test passed without evidence.
