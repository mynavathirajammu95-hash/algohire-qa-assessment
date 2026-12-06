# Bug Reports – Algohire QA Assessment

**Prepared by:** Mynavathi Kasthuriraja  
**Test date:** 5 December 2026  
**Applications tested:** Shady Meadows B&B website (https://automationintesting.online/), Restful Booker API (https://restful-booker.herokuapp.com/), and the `algohire_qa` PostgreSQL database

## Summary

| ID | Title | Type | Severity | Priority | Status |
|---|---|---|---|---|---|
| [BUG-001](#bug-001) | Room cards are intermittently missing from the Our Rooms section | UI | High | High | Open |
| [BUG-002](#bug-002) | Suite room reservation page fails to load (“This page couldn’t load”) | UI | High | High | Open |
| [BUG-003](#bug-003) | Room images, descriptions and details intermittently missing or placeholder in the Rooms section | UI | Medium | Medium | Open |
| [BUG-004](#bug-004) | Amenities navigation does not display an Amenities section | UI | Medium | Medium | Open |
| [BUG-005](#bug-005) | Footer Quick Links (Rooms, Booking, Contact) do not navigate to their sections | UI | Medium | Medium | Open |
| [BUG-006](#bug-006) | Reversed booking dates are accepted and produce a negative-night, negative-price booking page | UI | High | High | Open |
| [BUG-007](#bug-007) | Past dates are accepted when checking availability and booking | UI | Medium | Medium | Open |
| [BUG-008](#bug-008) | Booking an already-booked room and dates shows a generic page error | UI | Medium | Medium | Open |
| [BUG-009](#bug-009) | Logout button is shown on the admin login page before login | UI | Low | Low | Open |
| [API-BUG-001](#api-bug-001) | 500 Internal Server Error when creating a booking without totalprice | API | High | High | Open |
| [API-BUG-002](#api-bug-002) | API accepts a string for totalprice and stores null | API | Medium | Medium | Open |
| [API-BUG-003](#api-bug-003) | API accepts a checkout date earlier than the check-in date | API | High | High | Open |
| [API-BUG-004](#api-bug-004) | API accepts bookings with overlapping dates | API | Medium | Medium | Open |
| [API-BUG-005](#api-bug-005) | DELETE /booking/{id} returns 201 Created | API | Low | Low | Open |
| [API-BUG-006](#api-bug-006) | GET after PUT returns different data from the update | API | Medium | Medium | Open |
| [DATA-BUG-001](#data-bug-001) | Duplicate payment records for the same booking | Database | High | High | Open |

**16 defects logged:** 6 High, 8 Medium, 2 Low (no Critical). One environment observation (OBS-001) is recorded separately.

## Severity and priority definitions

| Level | Severity (impact on the product) | Priority (urgency to fix) |
|---|---|---|
| **High** | Wrong or unusable results in the main booking flow, server errors, or data integrity risks | Fix before release |
| **Medium** | Incorrect behaviour or missing validation with a workaround | Fix in the next release |
| **Low** | Cosmetic or non-standard behaviour with no data impact | Fix when convenient |

## Cross-reference to the Excel defect logs

| This report | Website workbook (`Defects` sheet) | API workbook (`Defects` sheet) |
|---|---|---|
| BUG-001 to BUG-003 | D-01, D-02, D-03 | – |
| BUG-009 | D-04 | – |
| OBS-001 | D-05 | – |
| BUG-004 to BUG-008 | D-06, D-07, D-08, D-09, D-10 | – |
| API-BUG-001 | – | API-D01 |
| API-BUG-003 | – | API-D02 |
| API-BUG-002 | – | API-D03 |
| API-BUG-005 | – | API-D04 |
| API-BUG-006 | – | API-D05 |
| API-BUG-004 | – | API-D06 |
| DATA-BUG-001 | – | – (database audit, see `sql/`) |

---

# Website defects

## BUG-001 – Room cards are intermittently missing from the Our Rooms section

| Field | Details |
|---|---|
| **Type** | UI |
| **Module** | Booking / Our Rooms |
| **Severity** | High |
| **Priority** | High |
| **Status** | Open |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **URL / Endpoint** | https://automationintesting.online/ |
| **Related test case(s)** | TC-08 |
| **Reproducibility** | Intermittent – room cards appeared on some attempts and were missing on others. |

**Preconditions:** Website is accessible.

**Steps to reproduce**

1. Open the website.
2. Click Booking in the navigation menu.
3. Observe the Booking section.
4. Check whether room cards are displayed in the Our Rooms section.
5. Repeat the navigation several times.

**Expected result**

Room cards with room details, prices and Book Now buttons are displayed consistently.

**Actual result**

Room cards appeared on some attempts. On other attempts only the heading and tagline were displayed, with no room cards.

**Impact**

Users may be unable to see available rooms and cannot proceed with a reservation.

**Note**

The site is a shared public demo, so room data may also be changed by other users (see OBS-001).

**Evidence**

- `TC-08_01-booking-section.png`
- `TC-08_02-booking-section.png`

---

## BUG-002 – Suite room reservation page fails to load (“This page couldn’t load”)

| Field | Details |
|---|---|
| **Type** | UI |
| **Module** | Rooms / Suite reservation |
| **Severity** | High |
| **Priority** | High |
| **Status** | Open |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **URL / Endpoint** | https://automationintesting.online/reservation/3 |
| **Related test case(s)** | TC-11, TC-06, TC-12 |
| **Reproducibility** | Intermittent – failed at 11:47 AM (TC-11); the Suite reservation page loaded normally on other attempts (TC-06, TC-12). |

**Preconditions:** Website is accessible and the Rooms section is open.

**Steps to reproduce**

1. Open the Rooms section.
2. Locate the Suite room.
3. Click the Suite room Book Now button.
4. Wait for about 15 seconds.
5. Observe the result.
6. Click Reload and observe again.

**Expected result**

The Suite reservation page opens and displays room details, the booking calendar and reservation options.

**Actual result**

The page took about 15 seconds to load, then showed the error “This page couldn’t load. Reload to try again, or go back.” (URL: /reservation/3). Reloading started the loading process again.

**Impact**

Users cannot book the Suite (the highest-priced room, £225 per night) while the error occurs.

**Evidence**

- `TC-11-suite-room-error.png`

---

## BUG-003 – Room images, descriptions and details intermittently missing or placeholder in the Rooms section

| Field | Details |
|---|---|
| **Type** | UI |
| **Module** | Rooms |
| **Severity** | Medium |
| **Priority** | Medium |
| **Status** | Open |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **URL / Endpoint** | https://automationintesting.online/ |
| **Related test case(s)** | TC-12 |
| **Reproducibility** | Intermittent – observed across multiple reload attempts. |

**Preconditions:** Website is accessible and the Rooms section is open.

**Steps to reproduce**

1. Open the website.
2. Navigate to the Rooms section.
3. Observe the Single, Double and Suite room cards.
4. Check the room names, descriptions, amenities, images and prices.
5. Reload the page several times.
6. Compare the displayed room details across attempts.

**Test data**

- Single room: £100 per night
- Double room: £150 per night
- Suite: £225 per night

**Expected result**

All three room types (Single, Double and Suite) consistently display their correct descriptions, amenities, images and prices.

**Actual result**

Room details were displayed inconsistently across reloads:

- On some attempts all three rooms appeared with correct details and prices.
- On other attempts only the Rooms section heading was displayed.
- On some attempts only the Single room appeared, with a broken image, the placeholder text “Please enter a description for this room” and different amenities (TV, Views).

**Impact**

Users may not see correct descriptions, amenities or prices, which affects room selection and reservation.

**Possible cause**

The same instability as BUG-001. The placeholder rooms match room data added by other users of the shared demo site (OBS-001).

**Evidence**

- `TC-12_01-room-details-error.png`
- `TC-12_02-room-details.png`
- `TC-12_03-room-single-details.png`
- `TC-12_04-room-double-details.png`
- `TC-12_05-room-suite-details.png`

---

## BUG-004 – Amenities navigation does not display an Amenities section

| Field | Details |
|---|---|
| **Type** | UI |
| **Module** | Navigation / Amenities |
| **Severity** | Medium |
| **Priority** | Medium |
| **Status** | Open |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **URL / Endpoint** | https://automationintesting.online/#amenities |
| **Related test case(s)** | TC-17 |
| **Reproducibility** | Observed during TC-17; a recheck is recommended to confirm consistency. |

**Steps to reproduce**

1. Open the website homepage.
2. Click Amenities in the navigation menu.
3. Observe the URL and the displayed content.

**Expected result**

Clicking Amenities navigates to /#amenities and displays the Amenities section.

**Actual result**

The URL changes to /#amenities, but no Amenities section is displayed. The page stays on the Our Rooms and Our Location content and does not scroll to a new section.

**Impact**

Users cannot jump to information about the property’s facilities.

**Evidence**

- `TC-17-amenities-navigation.png`

---

## BUG-005 – Footer Quick Links (Rooms, Booking, Contact) do not navigate to their sections

| Field | Details |
|---|---|
| **Type** | UI |
| **Module** | Footer / Quick Links |
| **Severity** | Medium |
| **Priority** | Medium |
| **Status** | Open |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **URL / Endpoint** | https://automationintesting.online/ |
| **Related test case(s)** | TC-19 |
| **Reproducibility** | Always – reproduced on repeated clicks for all three links. |

**Steps to reproduce**

1. Open the website homepage.
2. Scroll down to the footer.
3. Click the Home link and observe the result.
4. Click the Rooms link and observe the result.
5. Click the Booking link and observe the result.
6. Click the Contact link and observe the result.

**Expected result**

Each footer link goes to its section: Home → /#, Rooms → /#rooms, Booking → /#booking, Contact → /#contact.

**Actual result**

Home correctly returned to the top of the homepage. Clicking Rooms, Booking and Contact changed the URL to /# only and returned to the top of the homepage instead of the matching sections. The header menu links to the same sections work correctly.

**Impact**

Users cannot reach the Rooms, Booking and Contact sections from the footer.

**Evidence**

- `TC-19_01-footer-home.png`
- `TC-19_02-footer-rooms.png`
- `TC-19_03-footer-booking.png`
- `TC-19_04-footer-contact.png`

---

## BUG-006 – Reversed booking dates are accepted and produce a negative-night, negative-price booking page

| Field | Details |
|---|---|
| **Type** | UI |
| **Module** | Booking / Date validation / Price calculation |
| **Severity** | High |
| **Priority** | High |
| **Status** | Open |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **URL / Endpoint** | https://automationintesting.online/ |
| **Related test case(s)** | TC-22 |
| **Reproducibility** | Always – reproduced as described. Whether the booking can be completed with reversed dates was not tested, to avoid creating invalid data on the shared site. |

**Steps to reproduce**

1. Open the website homepage.
2. Enter Check In 12/12/2026.
3. Enter Check Out 10/12/2026.
4. Click Check Availability.
5. Click Book Now on a displayed room.
6. Observe the reservation URL, calendar and Price Summary.

**Test data**

- Check In: 12/12/2026
- Check Out: 10/12/2026

**Expected result**

The application prevents a Check Out date earlier than the Check In date, or shows a clear validation message. It does not open a booking page or calculate a negative price.

**Actual result**

The application accepted the dates with no validation message. The reservation page opened at `/reservation/1?checkin=2026-12-12&checkout=2026-12-10`. The calendar showed only 12 December selected, and the Price Summary showed **£100 × -2 nights = -£200**.

**Impact**

Users can proceed with invalid dates and see an incorrect negative total.

**Related defects**

API-BUG-003 shows that the API also accepts reversed dates, so the missing validation is in the backend as well as the front end.

**Evidence**

- `TC-22_01-reversed-dates.png`
- `TC-22_02-result.png`
- `TC-22_03-negative-nights.png`

---

## BUG-007 – Past dates are accepted when checking availability and booking

| Field | Details |
|---|---|
| **Type** | UI |
| **Module** | Booking / Date validation |
| **Severity** | Medium |
| **Priority** | Medium |
| **Status** | Open |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **URL / Endpoint** | https://automationintesting.online/ |
| **Related test case(s)** | TC-23 |
| **Reproducibility** | Always – reproduced on the Single, Double and Suite reservation pages. |

**Steps to reproduce**

1. Open the website homepage.
2. Enter Check In 01/01/2026.
3. Enter Check Out 03/01/2026.
4. Click Check Availability.
5. Click Book Now for the Single, Double and Suite rooms.
6. Check each reservation page and calendar.

**Test data**

- Check In: 01/01/2026
- Check Out: 03/01/2026

**Expected result**

Past dates are rejected or cannot be selected, or a validation message is shown.

**Actual result**

The application accepted the past dates and displayed available rooms with no validation message. All three reservation pages opened with the past dates already selected in their calendars.

**Impact**

Users may start reservations for dates that have already passed.

**Evidence**

- `TC-23_01-past-dates.png`
- `TC-23_02-result.png`
- `TC-23_03-reservation-page-single-room.png`
- `TC-23_04-reservation-page-double-room.png`
- `TC-23_05-reservation-page-suite-room.png`

---

## BUG-008 – Booking an already-booked room and dates shows a generic page error

| Field | Details |
|---|---|
| **Type** | UI |
| **Module** | Booking / Reservation |
| **Severity** | Medium |
| **Priority** | Medium |
| **Status** | Open |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **URL / Endpoint** | https://automationintesting.online/ |
| **Related test case(s)** | TC-30 |
| **Reproducibility** | Observed once; a retry is recommended. |

**Preconditions:** A booking for a room and date range has been confirmed; the same room and dates are used for the second attempt.

**Steps to reproduce**

1. Complete a booking for a room for specific dates (5–6 December 2026, Single Room).
2. Confirm that the first booking succeeds.
3. Attempt to book the same room for the same dates again.
4. Enter the required details and click Reserve Now.

**Expected result**

The application rejects the second booking and clearly says the room is unavailable for the selected dates.

**Actual result**

The page showed the error “This page couldn’t load. Reload to try again, or go back.” No booking confirmation appeared and no message said the room was unavailable. This is the same error page as BUG-002.

**Impact**

The outcome of the second booking attempt is unclear to the user, who receives a generic page error and no availability information.

**Evidence**

- `TC-30_01-dates-unavailable.png`
- `TC-30_02-second-booking-form-filled.png`
- `TC-30_03-second-booking-result.png`

---

## BUG-009 – Logout button is shown on the admin login page before login

| Field | Details |
|---|---|
| **Type** | UI |
| **Module** | Admin / Login |
| **Severity** | Low |
| **Priority** | Low |
| **Status** | Open |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **URL / Endpoint** | https://automationintesting.online/admin |
| **Related test case(s)** | TC-14, TC-20 |
| **Reproducibility** | Always. |

**Steps to reproduce**

1. Click Admin in the navigation menu (or open /admin).
2. Observe the top bar of the login page.

**Expected result**

No Logout button is shown until a user is logged in.

**Actual result**

A red Logout button is displayed in the top-right of the login page, next to the Front Page link, although no user is logged in.

**Impact**

Minor interface inconsistency that may confuse users.

**Evidence**

- `TC-14-admin-login.png`
- `TC-20_01-admin-login.png`

---

# API defects

## API-BUG-001 – 500 Internal Server Error when creating a booking without totalprice

| Field | Details |
|---|---|
| **Type** | API |
| **Module** | Booking API – create booking |
| **Severity** | High |
| **Priority** | High |
| **Status** | Open |
| **Environment** | Postman / Windows / Laptop – https://restful-booker.herokuapp.com/ |
| **URL / Endpoint** | POST /booking |
| **Related test case(s)** | TC-API-11 |
| **Reproducibility** | Always – the same result on 2 of 2 attempts. |

**Steps to reproduce**

1. Send a POST request to `/booking`.
2. Provide valid JSON booking details.
3. Omit the `totalprice` field.
4. Send the request.

**Expected result**

A clear validation response (4xx) that names the missing field.

**Actual result**

The API returned **500 Internal Server Error**.

**Impact**

A client error causes a server error, which hides the real problem from API consumers and may point to unhandled exceptions.

**Evidence**

- `API-11-missing-totalprice-500.png`

---

## API-BUG-002 – API accepts a string for totalprice and stores null

| Field | Details |
|---|---|
| **Type** | API |
| **Module** | Booking API – create booking |
| **Severity** | Medium |
| **Priority** | Medium |
| **Status** | Open |
| **Environment** | Postman / Windows / Laptop – https://restful-booker.herokuapp.com/ |
| **URL / Endpoint** | POST /booking |
| **Related test case(s)** | TC-API-13 |
| **Reproducibility** | Always – 1 of 1 attempt. |

**Steps to reproduce**

1. Open Postman and select the POST method.
2. Enter `https://restful-booker.herokuapp.com/booking`.
3. Select Body → raw → JSON.
4. Enter valid booking details with `"totalprice": "one hundred"`.
5. Click Send.

**Expected result**

The API rejects the request with a validation response because totalprice must be numeric.

**Actual result**

The API accepted the request and created booking ID 1455. The response returned `totalprice` as `null`.

**Impact**

Bookings can be stored without a price, which breaks reporting and payment calculations.

**Evidence**

- `API-13-invalid-totalprice-type.png`

---

## API-BUG-003 – API accepts a checkout date earlier than the check-in date

| Field | Details |
|---|---|
| **Type** | API |
| **Module** | Booking API – create booking |
| **Severity** | High |
| **Priority** | High |
| **Status** | Open |
| **Environment** | Postman / Windows / Laptop – https://restful-booker.herokuapp.com/ |
| **URL / Endpoint** | POST /booking |
| **Related test case(s)** | TC-API-12, TC-API-16 |
| **Reproducibility** | Always – reproduced in 2 of 2 runs (booking IDs 3767 and 1467). |

**Steps to reproduce**

1. Open Postman and select the POST method.
2. Enter the `/booking` endpoint.
3. Select Body → raw → JSON.
4. Enter valid booking details with a checkout date earlier than the check-in date.
5. Click Send and check the response.

**Test data**

- TC-API-12: check-in 2026-12-15, checkout 2026-12-10
- TC-API-16: check-in 2026-12-10, checkout 2026-12-08

**Expected result**

The API rejects the request with a validation error because checkout is earlier than check-in. No booking is created.

**Actual result**

The API accepted the invalid date range and returned a successful response (booking IDs 3767 and 1467).

**Impact**

Invalid booking records may be stored, leading to wrong reservation dates, availability calculations and reports.

**Possible root cause**

The API does not validate the checkout date against the check-in date before creating a booking. The same gap appears in the website (BUG-006).

**Recommendation**

Add server-side validation so that checkout is always later than check-in.

**Evidence**

- `API-12-invalid-date-range.png`
- `API-16-Invalid-Booking-Date.png`

---

## API-BUG-004 – API accepts bookings with overlapping dates

| Field | Details |
|---|---|
| **Type** | API |
| **Module** | Booking API – create booking |
| **Severity** | Medium |
| **Priority** | Medium |
| **Status** | Open |
| **Environment** | Postman / Windows / Laptop – https://restful-booker.herokuapp.com/ |
| **URL / Endpoint** | POST /booking |
| **Related test case(s)** | TC-API-17 |
| **Reproducibility** | Always – 1 of 1 attempt. |

**Steps to reproduce**

1. Send a POST request to `/booking` with valid details for the first reservation dates.
2. Confirm that the first booking is created.
3. Send another POST request with different guest details and overlapping dates.
4. Send and check the response.
5. Compare the dates and returned booking IDs.

**Test data**

- First booking: ID 2395, check-in 2026-12-10, checkout 2026-12-12
- Second booking: ID 3751, check-in 2026-12-11, checkout 2026-12-13

**Expected result**

The API checks availability and prevents conflicting bookings for the same room on overlapping dates.

**Actual result**

The API accepted the second booking request and returned booking ID 3751, despite the overlapping dates.

**Impact**

If availability is not checked, several guests could receive conflicting reservations for the same room.

**Limitation**

The standard `/booking` endpoint has no room ID. The test confirms that overlapping date ranges are accepted but cannot confirm that both bookings are for the same room. Severity is Medium until the requirement is clarified.

**Recommendation**

Add server-side availability validation and prevent overlapping confirmed reservations for the same room.

**Evidence**

- `API-17-Overlapping-Booking.png`

---

## API-BUG-005 – DELETE /booking/{id} returns 201 Created

| Field | Details |
|---|---|
| **Type** | API |
| **Module** | Booking API – delete booking |
| **Severity** | Low |
| **Priority** | Low |
| **Status** | Open |
| **Environment** | Postman / Windows / Laptop – https://restful-booker.herokuapp.com/ |
| **URL / Endpoint** | DELETE /booking/{id} |
| **Related test case(s)** | TC-API-08 |
| **Reproducibility** | Always – 1 of 1 attempt. |

**Steps to reproduce**

1. Send a DELETE request for an existing booking with authentication configured.
2. Check the status code.
3. Send a GET for the same ID (TC-API-09) to confirm deletion.

**Expected result**

A standard success code such as 200 OK or 204 No Content.

**Actual result**

The API returned **201 Created**, which normally means a resource was created. The booking was deleted correctly, confirmed by a 404 Not Found on the follow-up GET.

**Impact**

Non-standard status code that may confuse API consumers; no data impact.

**Evidence**

- `API-08-delete-booking.png`
- `API-09-verify-deleted-booking.png`

---

## API-BUG-006 – GET after PUT returns different data from the update

| Field | Details |
|---|---|
| **Type** | API |
| **Module** | Booking API – update / retrieve |
| **Severity** | Medium |
| **Priority** | Medium |
| **Status** | Open |
| **Environment** | Postman / Windows / Laptop – https://restful-booker.herokuapp.com/ |
| **URL / Endpoint** | GET /booking/{id} |
| **Related test case(s)** | TC-API-06 |
| **Reproducibility** | Observed once; retest needed. |

**Steps to reproduce**

1. Update a booking with a PUT request (TC-API-05).
2. Send a GET request for the same booking ID.
3. Compare the returned values with the values sent.

**Expected result**

The GET returns the updated values (Updated Guest, totalprice 340, Lunch).

**Actual result**

The GET returned default booking data (Josh Allen, totalprice 111, 2018 dates) and not the updated values.

**Impact**

If the API does not return what was saved, clients cannot trust update results.

**Possible causes**

The shared demo API may have reset the booking between the two requests, or a different booking ID was used (the notes record ID 986 for TC-API-03, while TC-API-05 to TC-API-07 use 2037). Retest by creating a booking, then updating and retrieving the same ID straight away.

**Evidence**

- `API-06-verify-put-update.png`

---

# Database defects

## DATA-BUG-001 – Duplicate payment records for the same booking

| Field | Details |
|---|---|
| **Type** | Database |
| **Module** | Payments |
| **Severity** | High |
| **Priority** | High |
| **Status** | Open |
| **Environment** | PostgreSQL – database `algohire_qa` |
| **Related test case(s)** | Audit query 5.8 |
| **Reproducibility** | Consistent – returned by the duplicate payment audit query. |

**Steps to reproduce**

1. Run the duplicate payment audit query (Query 5.8) against the `algohire_qa` database.
2. Review the returned payment records for booking ID 2.

**Expected result**

Each payment transaction is recorded once. Duplicate payment records for the same booking, amount and payment type are prevented or clearly identified.

**Actual result**

The audit returned two captured charge records for booking ID 2, each with an amount of 7500.

| Booking ID | Amount | Payment type | Status | Duplicate count | Payment IDs |
|---|---:|---|---|---:|---|
| 2 | 7500 | charge | captured | 2 | 2, 3 |

**Impact**

Duplicate payment records can make payment reports wrong and, if both are real transactions, a customer could be charged twice.

**Recommendation**

Investigate whether the records are duplicate transactions. Add duplicate-prevention controls such as a unique transaction identifier and idempotency handling.

**Evidence**

- `sql/queries.sql (Query 5.8) and its output screenshot in `evidence/``

---

---

# Environment observation

## OBS-001 – Room data on the shared demo site changes between test attempts

| Field | Details |
|---|---|
| **Type** | Environment observation (not counted as a defect) |
| **Environment** | Google Chrome 158 / Windows / Laptop (1366 × 768) |
| **Related test case(s)** | TC-06, TC-12, TC-21, TC-34 |

**Observation**

The demo site is public and shared, so other users can add, change or delete rooms, and the data resets periodically. Room data changed between attempts:

- At about 1:20 PM the homepage showed extra rooms named “Single” at £99 with a broken image and placeholder text, and the Suite was missing. At 1:26 PM the original Single (£100), Double (£150) and Suite (£225) were back.
- At 4:08 PM the admin Rooms list showed 101 Single £99, 102 Double £123, 103 Family £432 and 104 Double £12. At 4:18 PM it showed the original Single £100, Double £150 and Suite £225.
- The Suite calendar showed an Unavailable period in TC-06 but not in TC-12.

**Effect on testing**

Tests that depend on room data record the behaviour at the time of each run. Each screenshot carries its timestamp. This is a likely contributor to BUG-001 and BUG-003.

**Evidence**

- `TC-21_04-earlier-run-dates.png`, `TC-21_05-earlier-run-rooms-changed.png`, `TC-34_02-dashboard.png`