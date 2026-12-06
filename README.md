# Algohire QA Engineer Take-Home Assessment

## Submission Index

- `report/` — Assessment report and test strategy
- `test-cases/` — Website and API test cases
- `api/` — Postman API collection
- `sql/` — SQL queries and database checks
- `evidence/` — Screenshots and test execution evidence
- `automation/` — Playwright UI automation tests and related notes

## Scope

This repository contains testing deliverables for the Algohire QA Engineer take-home assessment.

Testing covers the Shady Meadows B&B booking application, including:
- Website UI and booking workflows
- REST API requests and response validation
- Database checks using SQL
- Playwright UI automation
- Postman API test scripts and assertions

## Test Environment

- Operating system: Windows
- UI automation tool: Playwright
- API testing tool: Postman
- Database: PostgreSQL
- Application under test: Shady Meadows B&B booking application
- Test data: Synthetic test booking details

## Automation Status

### Playwright UI Automation
- TC-UI-01 to TC-UI-05 — 5/5 tests passed
- Latest run: `npx playwright test`
- Booking confirmation returned HTTP 201

### Postman API Automation

- Create Booking — 3/3 tests passed
- Get Booking by ID — 2/2 tests passed
- Create Auth Token — test script added; execution result not included in the available evidence

Automation evidence is saved in the `evidence/` folder.

## How to Run Automation

From the project root, run:

```powershell
cd automation
npm install
npx playwright test

## Video Walkthrough

https://screenrec.com/share/gNxhC0JK91

## AI Use Disclosure

AI tools were used to support test planning and documentation. All reported findings were verified through my own testing, and I can explain the test approach, evidence, and results.