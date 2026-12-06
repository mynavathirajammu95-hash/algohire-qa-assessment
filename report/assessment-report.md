# Test Strategy – Algohire QA Assessment

**Prepared by:** Mynavathi Kasthuriraja  
**Application:** Shady Meadows B&B booking application (website, REST API and PostgreSQL database)

## 1. Strategy overview

The aim of testing is to verify that users can search for room availability, view accurate room details and prices, and complete reservations reliably. Testing concentrates on the critical booking workflow, data integrity, API validation and clear error handling.

The strategy is **risk-based**. High-risk scenarios such as invalid booking dates, overlapping reservations, incorrect prices, duplicate payments and failed booking requests get the most attention. Testing combines UI checks, API tests and database validation.

Defects are documented with reproducible steps, expected and actual results, severity, priority and screenshot evidence (see `bug-reports.md`).

## 2. Test pyramid

```
            /\
           /  \      End-to-end: a few critical journeys
          /----\
         /      \    UI: key screens and interactions
        /--------\
       /          \  API and database: the most checks, fastest feedback
      /------------\
```

| Level | Share of effort | What is tested |
|---|---|---|
| **API and database (base)** | Largest | Required fields, data types, booking dates, responses, authentication and database consistency |
| **UI (middle)** | Medium | Room details, availability search, date validation, reservation form behaviour, navigation, responsive layout, and Playwright UI automation |
| **End-to-end (top)** | Smallest | Search for a room, complete a reservation and verify the confirmation |

This gives fast feedback from the lower levels while still covering the whole booking journey. High-risk scenarios are tested at the API and database levels where possible.

## 3. Risk-based priorities and results

| Risk area | Why it matters | Test level | Findings in this assessment |
|---|---|---|---|
| Booking date validation | Wrong prices, invalid bookings and double bookings | API and UI | BUG-006, BUG-007, API-BUG-003, API-BUG-004 |
| Required fields and data types | Server errors and bookings stored without a price | API | API-BUG-001, API-BUG-002 |
| Room and price display | Users cannot see or choose a room | UI | BUG-001, BUG-002, BUG-003 |
| Payment data integrity | Duplicate or mismatched charges | Database | DATA-BUG-001 |
| Error handling and navigation | Users get no clear guidance | UI | BUG-004, BUG-005, BUG-008, BUG-009 |

## 4. Smoke, regression and release checklist

**Smoke testing**

- Confirm the application and booking pages load.
- Verify that room listings and room details are displayed.
- Search availability using valid dates.
- Complete one reservation and confirm the booking result.
- Check that the booking API responds successfully to a valid request.

**Regression testing**

- Recheck room availability and date validation.
- Verify booking creation, retrieval and update behaviour.
- Confirm that prices and booking details are consistent across the UI, API and database.
- Retest reported defects, including invalid dates, overlapping reservations and duplicate payment records.
- Verify error handling for invalid or incomplete requests.

**Release checklist**

- All critical smoke tests pass.
- No open critical or high-severity defects remain without an approved decision.
- Regression results are reviewed and documented.
- Booking and payment data integrity checks pass.
- Test evidence and known limitations are documented.
- Release approval is recorded by the responsible team.

## 5. Test data and flaky tests

**Test data**

- Use dedicated test records and avoid changing unrelated or production data.
- Include valid and invalid booking dates, missing fields, incorrect data types and boundary values.
- Cover rooms with valid, missing and zero prices; guests with valid and invalid contact details; and payments that are successful, failed, duplicate or mismatched.
- Keep test data identifiable, and reset or clean it up when needed.
- Use unique booking details when testing creation, and record the IDs used as evidence.

**Flaky tests**

- Treat a test as flaky when it passes and fails repeatedly without a relevant application change.
- Record the test, environment, run time, error and supporting evidence.
- Rerun the test to separate intermittent behaviour from a consistent defect.
- Check for timing issues, shared test data, environment instability and test-order dependencies.
- Do not dismiss a failure as flaky without investigation. Track it until the cause is understood or the test is corrected.

*Applied in this assessment:* several UI results changed between attempts because the demo site is shared (OBS-001). These were recorded as intermittent defects (BUG-001, BUG-002, BUG-003) with timestamps and screenshots, not discarded as flaky.

## 6.1 Playwright UI Automation

**Objective:** Automate key user interface workflows and verify that the booking application behaves as expected.

**Tool:** Playwright

#### Execution summary

| Test Case | Scenario | Result |
|---|---|---|
| TC-UI-01 | Verify Single Room details | Completed |
| TC-UI-02 | Verify booking panel opens after Reserve Now | Completed |
| TC-UI-03 | Inspect booking form fields | Completed |
| TC-UI-04 | Verify required-field validation | Completed |
| TC-UI-05 | Verify booking confirmation with valid details | Passed |

#### TC-UI-05 result

- The booking request returned HTTP 201.
- Booking ID 7 was generated.
- Test evidence was saved in the `evidence/` folder.

#### Playwright automation notes

- Playwright was used to automate the UI tests.
- Test evidence is included with the assessment artifacts.
- Unique test data is preferred to reduce conflicts on the shared demo site.

## 6.2 API Automation (Postman)

**Objective:** Automate API checks and validate response status codes, response time, and response data.

**Tool:** Postman

#### Automated requests and results

| Request | Automated checks | Result |
|---|---|---|
| TC-API-04-Create-Auth-Token-200-OK | Checks that the response status is 200, response time is below 1000 ms, and the response contains a token with a string value. The token is saved to the environment. | Test script and assertions added; result not visible in the supplied screenshot |
| TC-API-03-Create-Booking-200-OK | Checks that the response status is 200, response time is below 1000 ms, and the response contains the booking ID and booking details. The booking ID is saved to the environment. | 3/3 tests passed |
| TC-API-02-Variable-Booking-ID-200-OK-auto | Uses the saved booking ID to retrieve the booking. Checks that the response status is 200 and the response contains booking details, including `firstname`, `lastname`, and `totalprice`. | 2/2 tests passed |

#### API automation implementation

- Postman test scripts use assertions to verify API responses.
- The authentication request saves the returned token to the environment for use by later requests.
- The create-booking request saves the returned booking ID to the environment.
- The Get Booking by ID request uses the saved booking ID in its URL.
- These environment variables help pass data between requests and reduce the need to enter values manually.

#### API automation results

The supplied screenshots show that the Create Booking request returned HTTP 200 with 3/3 tests passing. The Get Booking by ID request returned HTTP 200 with 2/2 tests passing.

The Auth Token screenshot shows the test script and assertions, but does not show its execution result. Therefore, the authentication test result is not reported here.

#### Evidence

The following Postman screenshots are included in the `evidence/` folder:

- `AUTO-01-Auth-Token-Tests` — authentication token test script and assertions.
- `AUTO-02-Create-Booking-Tests` — booking creation response and test results.
- `AUTO-03-Get-Booking-Tests` — booking retrieval response and test results.

These screenshots provide evidence of the Postman test scripts, response details, and displayed test results.

## 7. Quality metrics

| Metric | What it shows | Current value |
|---|---|---|
| **Test pass rate** | Percentage of executed test cases that pass | 75.0% (42 of 56): UI 79.5% (31 of 39), API 64.7% (11 of 17) |
| **Defect leakage** | Defects found after release that testing missed, which shows coverage gaps | Not applicable (pre-release assessment) |
| **Critical and high-severity defects open** | Open blockers at release; the target is zero unless an exception is approved | 6 High, 0 Critical |

A high pass rate alone does not prove readiness for release, so metrics are reviewed together with the test results and defect details.

## 8. Prioritised improvements

| # | Priority | Problem | Proposed change | Effort | Expected value | Linked defects |
|---|---|---|---|---|---|---|
| 1 | High | Invalid booking dates may be accepted. | Validate that check-out is after check-in and reject past dates where applicable. | Low | High | BUG-006, BUG-007, API-BUG-003 |
| 2 | High | The same room may be booked for overlapping dates. | Add room-and-date conflict checks before confirming a reservation. | Medium | High | API-BUG-004, BUG-008 |
| 3 | High | Payment records may be duplicated or inconsistent with bookings. | Prevent duplicate payment records and validate payment amounts and statuses against the booking. | Medium | High | DATA-BUG-001 |
| 4 | High | Missing or wrongly typed input may cause server errors or unexpected responses. | Validate required fields and data types, and return clear client errors. | Medium | High | API-BUG-001, API-BUG-002 |
| 5 | Medium | Invalid references, prices, or contact details may be accepted, and errors may be unclear. | Enforce valid room, guest, and payment references; validate prices and contact details; return consistent error messages. | Medium | Medium–High | BUG-002, BUG-008 |