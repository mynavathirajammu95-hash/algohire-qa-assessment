# Algohire QA Assessment – Test Execution Notes

**Prepared by:** Mynavathi Kasthuriraja  
**Test date:** 5 December 2026

These notes record what was done and observed during each test, with the time, device and screenshot name, so every result can be traced to evidence. Results link to the test case workbooks and to `bug-reports.md`.

## 1. Environment details

| Item | Details |
|---|---|
| Date | 5 December 2026 |
| Time zone | IST (UTC+05:30) |
| Browser | Google Chrome, version 158 |
| Operating system | Windows |
| Device | Laptop |
| Screen resolution | 1366 × 768 |
| Website under test | https://automationintesting.online/ |
| API under test | https://restful-booker.herokuapp.com/ |
| API tool | Postman |
| Database | PostgreSQL, database `algohire_qa` |

## 2. Website test execution notes

### EX1 – Homepage (exploratory)

- **Time:** 10:00 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the public booking website.
- **What I saw:** Homepage displayed Shady Meadows B&B, the navigation menu, the hotel description and the Book Now button.
- **Screenshot filename:** `EX1-homepage.png`

### EX2 – Rooms section (covers TC-01 and TC-02)

- **Time:** 10:09 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the Rooms section.
- **What I saw:** Three room types were displayed with descriptions, amenities, prices (£100, £150, £225) and Book now buttons.
- **Screenshot filename:** `EX2-rooms.png`
- **Result:** Pass

### TC-03 – Verify room amenities are displayed

- **Time:** 10:09 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Checked the amenities shown for the Single, Double and Suite rooms.
- **What I saw:** Single: TV, WiFi, Safe. Double: TV, Radio, Safe. Suite: Radio, WiFi, Safe.
- **Screenshot filename:** `EX2-rooms.png`
- **Result:** Pass

### TC-04 – Verify Single room reservation page opens with the correct room

- **Time:** 10:22 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Book now under the Single room.
- **What I saw:** The Single Room reservation page opened (/reservation/1) with the booking form (Firstname, Lastname, Email, Phone), Price Summary (£140), Reserve Now and Cancel.
- **Screenshot filename:** `TC-04-single-booking.png`
- **Result:** Pass

### TC-05 – Verify Double room reservation page opens with the correct room

- **Time:** 10:27 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Book now under the Double room.
- **What I saw:** The Double Room reservation page opened (/reservation/2) with £150 per night, the calendar, Price Summary (£190) and Reserve Now.
- **Screenshot filename:** `TC-05-double-booking.png`
- **Result:** Pass

### TC-06 – Verify Suite room reservation page opens with the correct room

- **Time:** 10:29 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Book now under the Suite room.
- **What I saw:** The Suite Room reservation page opened (/reservation/3) with £225 per night, the calendar (with an Unavailable period in late December), Price Summary (£265) and Reserve Now.
- **Screenshot filename:** `TC-06-suite-booking.png`
- **Result:** Pass

### TC-07 – Verify Booking navigation

- **Time:** 11:02 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Booking in the navigation menu.
- **What I saw:** The Booking section opened (/#booking) and the Rooms section was also displayed on the page.
- **Screenshot filename:** `TC-07-booking.png`
- **Result:** Pass

### TC-08 – Verify Booking section content

- **Time:** 11:23 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Booking in the navigation menu and inspected the booking section and room cards. Repeated the navigation several times.
- **What I saw:** The page navigated to /#booking and displayed the date fields and the Check Availability button. Room cards appeared on some attempts but were missing on others (only the heading and tagline). On the next attempt (11:24 AM) clicking a room opened its reservation page with price, calendar, price summary and Reserve Now.
- **Screenshot filename:** `TC-08_01-booking-section.png`, `TC-08_02-booking-section.png`
- **Result:** Fail (intermittent)

### TC-09 – Verify Single room reservation page content

- **Time:** 11:36 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the Rooms section, located the Single room and clicked its Book Now button.
- **What I saw:**
  - Room: Single Room
  - Maximum guests: 2
  - Price: £100 per night
  - Reservation URL: /reservation/1?checkin=2026-12-05&checkout=2026-12-06
  - Price Summary: room charge £100, cleaning fee £25, service fee £15, total £140
  - Booking option: Reserve Now button displayed
- **Screenshot filename:** `TC-09-single-room-reservation.png`
- **Result:** Pass

### TC-10 – Verify Double room reservation page content

- **Time:** 11:43 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked the Book Now button for the Double room.
- **What I saw:** The Double Room reservation page opened (/reservation/2) with Max 2 guests, features TV, Radio and Safe, £150 per night, the calendar, Price Summary (£190) and Reserve Now.
- **Screenshot filename:** `TC-10-double-room-reservation.png`
- **Result:** Pass

### TC-11 – Verify Suite room reservation page content

- **Time:** 11:47 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked the Book Now button for the Suite room.
- **What I saw:** The browser went to https://automationintesting.online/reservation/3. The page took about 15 seconds to load, then showed the error “This page couldn’t load. Reload to try again, or go back.” Reloading started the loading process again.
- **Screenshot filename:** `TC-11-suite-room-error.png`
- **Result:** Fail (intermittent)

### TC-12 – Verify room details

- **Time:** 11:52 AM – 11:59 AM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Inspected the Single, Double and Suite room details (descriptions, amenities, images and prices). Repeated the check after reloading the page.
- **What I saw:** Room details appeared inconsistently. Sometimes all three rooms were displayed. On other attempts only the section heading appeared, or only the Single room appeared with a broken image and a placeholder description.
- **Screenshot filename:** `TC-12_01-room-details-error.png`, `TC-12_02-room-details.png`, `TC-12_03-room-single-details.png`, `TC-12_04-room-double-details.png`, `TC-12_05-room-suite-details.png`
- **Result:** Fail (intermittent)

### TC-13 – Verify Contact navigation

- **Time:** 12:07 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Contact in the navigation menu and inspected the Contact section and footer.
- **What I saw:** The page navigated to /#contact. A “Send Us a Message” form was displayed. The footer showed the address, phone number and email address.
- **Screenshot filename:** `TC-13-contact-section.png`
- **Result:** Pass

### TC-14 – Verify Admin navigation

- **Time:** 12:11 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Admin in the navigation menu and inspected the login page.
- **What I saw:** The page navigated to /admin and displayed Username and Password fields with a Login button. A Logout button was also shown in the top bar although no user was logged in (BUG-009).
- **Screenshot filename:** `TC-14-admin-login.png`
- **Result:** Pass

### TC-15 – Verify homepage Book Now navigation

- **Time:** 12:27 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked the Book Now button on the homepage.
- **What I saw:** The page navigated to /#booking and scrolled to the Check Availability & Book Your Stay section, with the Check In and Check Out fields and the Check Availability button. The Our Rooms section was displayed below it.
- **Screenshot filename:** `TC-15-homepage-book-now.png`
- **Result:** Pass

### TC-16 – Verify Rooms navigation

- **Time:** 12:48 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Rooms in the navigation menu.
- **What I saw:** The page navigated to /#rooms and displayed the Our Rooms section with three rooms: Single (£100), Double (£150) and Suite (£225), each with an image, description, amenities and a Book Now button.
- **Screenshot filename:** `TC-16-rooms-navigation.png`
- **Result:** Pass

### TC-17 – Verify Amenities navigation

- **Time:** 12:53 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Amenities in the navigation menu.
- **What I saw:** The URL changed to /#amenities, but no Amenities section was displayed. The page stayed on the Our Rooms and Our Location content and did not scroll to a new section (BUG-004).
- **Screenshot filename:** `TC-17-amenities-navigation.png`
- **Result:** Fail

### TC-18 – Verify Location navigation

- **Time:** 12:58 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Clicked Location in the navigation menu and checked the map and contact information.
- **What I saw:**
  - The URL changed to /#location.
  - The page scrolled to the Our Location section.
  - A map was displayed beside the Contact Information box.
  - Address: Shady Meadows B&B, Shadows valley, Newingtonfordburyshire, Dilbery, N1 1AA.
  - Phone: 012345678901. Email: fake@fakeemail.com.
  - A Getting Here description was displayed.
  - The Send Us a Message form appeared below the location section.
- **Screenshot filename:** `TC-18-location-navigation.png`
- **Result:** Pass

### TC-19 – Verify footer Quick Links

- **Time:** 01:01 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Scrolled to the footer and clicked Home, Rooms, Booking and Contact one by one.
- **What I saw:**
  - Home returned to the top of the homepage (/#) correctly.
  - Rooms changed the URL to /# and returned to the top of the homepage instead of the Rooms section.
  - Booking changed the URL to /# and returned to the top of the homepage instead of the Booking section.
  - Contact changed the URL to /# and returned to the top of the homepage instead of the Contact section.
- **Screenshot filename:** `TC-19_01-footer-home.png`, `TC-19_02-footer-rooms.png`, `TC-19_03-footer-booking.png`, `TC-19_04-footer-contact.png`
- **Result:** Fail

### TC-20 – Verify Admin Front Page link

- **Time:** 01:11 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the admin login page (/admin) and clicked the Front Page link in the top-right of the admin header.
- **What I saw:** Clicking Front Page navigated from /admin to the website homepage (https://automationintesting.online/).
- **Screenshot filename:** `TC-20_01-admin-login.png`, `TC-20_02-front-page.png`
- **Result:** Pass

### TC-21 – Verify Check Availability with valid dates

- **Time:** 01:26 PM (an earlier attempt at about 01:22 PM could not be verified), 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Entered Check In 10/12/2026 and Check Out 12/12/2026, then clicked Check Availability. Clicked Book Now on the Single room.
- **What I saw:** The Our Rooms section displayed three rooms: Single (£100), Double (£150) and Suite (£225), each with an image, description, amenities and a Book Now button. The Single room reservation page opened with 10–12 December selected (URL /reservation/1?checkin=2026-12-10&checkout=2026-12-12) and a price of £100 × 2 nights = £200. At the earlier attempt the room data on the shared demo site had been changed by other users (OBS-001).
- **Screenshot filename:** `TC-21_01-dates-entered.png`, `TC-21_02-availability-results.png`, `TC-21_03-dates-carried-to-booking.png`
- **Result:** Pass

### TC-22 – Verify Check Availability with Check Out before Check In

- **Time:** 01:32 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Entered Check In 12/12/2026 and Check Out 10/12/2026, clicked Check Availability, then clicked Book Now and inspected the reservation page.
- **What I saw:** The Our Rooms section was displayed with no error or validation message. The reservation page opened at /reservation/1?checkin=2026-12-12&checkout=2026-12-10 with only 12 December selected in the calendar. The Price Summary showed £100 × -2 nights = -£200 (BUG-006).
- **Screenshot filename:** `TC-22_01-reversed-dates.png`, `TC-22_02-result.png`, `TC-22_03-negative-nights.png`
- **Result:** Fail

### TC-23 – Verify Check Availability with a past date

- **Time:** 02:08 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Entered Check In 01/01/2026 and Check Out 03/01/2026, clicked Check Availability, checked the rooms, then clicked Book Now for the Single, Double and Suite rooms and checked each reservation calendar.
- **What I saw:**
  - The website displayed available rooms with no validation message.
  - The Single, Double and Suite reservation pages each opened with the past dates selected (BUG-007).
- **Screenshot filename:** `TC-23_01-past-dates.png`, `TC-23_02-result.png`, `TC-23_03-reservation-page-single-room.png`, `TC-23_04-reservation-page-double-room.png`, `TC-23_05-reservation-page-suite-room.png`
- **Result:** Fail

### TC-24 – Verify price calculation for a multi-night stay

- **Time:** 02:46 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Entered Check In and Check Out dates for a 3-night stay, clicked Check Availability, selected the Single Room with Book Now, and checked the dates and the Price Summary.
- **What I saw:**
  - The selected dates were carried to the Single Room reservation page.
  - Room charge: £100 × 3 nights = £300. Cleaning fee: £25. Service fee: £15. Total: £340.
  - The website calculated the 3-night total correctly.
- **Screenshot filename:** `TC-24-three-night-price-summary.png`
- **Result:** Pass

### TC-25 – Verify reservation with valid details

- **Time:** 02:51 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Entered valid dummy guest details for the Single Room reservation (5–6 December 2026) and clicked Reserve Now.
- **What I saw:** The booking panel changed to “Booking Confirmed” and showed “Your booking has been confirmed for the following dates: 2026-12-05 - 2026-12-06”. A Return home button was displayed.
- **Screenshot filename:** `TC-25_01-form-filled.png`, `TC-25_02-confirmation.png`
- **Result:** Pass

### TC-26 – Verify reservation with empty fields

- **Time:** 03:08 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Left all reservation fields empty and clicked Reserve Now.
- **What I saw:** A red error box with validation messages for the required fields was displayed. The booking form stayed open and no booking confirmation appeared.
- **Screenshot filename:** `TC-26_01-empty-form.png`, `TC-26_02-result.png`
- **Result:** Pass

### TC-27 – Verify reservation with invalid email

- **Time:** 03:02 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Entered valid dummy details except the email, entered the invalid email `abc@`, and clicked Reserve Now.
- **What I saw:** A red error message was displayed: “must be a well-formed email address”. The booking form stayed open and no booking confirmation appeared.
- **Screenshot filename:** `TC-27_01-invalid-email.png`, `TC-27_02-result.png`
- **Result:** Pass

### TC-28 – Verify reservation with invalid phone number

- **Time:** 03:03 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Entered valid dummy details except the phone number, entered the short number `12345`, and clicked Reserve Now.
- **What I saw:** A red phone number error message was displayed. The booking form stayed open and no booking confirmation appeared.
- **Screenshot filename:** `TC-28_01-invalid-phone.png`, `TC-28_02-result.png`
- **Result:** Pass

### TC-29 – Verify Cancel button on reservation form

- **Time:** 03:23 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the reservation form, clicked Cancel and observed the page.
- **What I saw:** The booking form closed and the calendar view returned. The Price Summary and Reserve Now button were visible. No booking was created.
- **Screenshot filename:** `TC-29_01-form-open.png`, `TC-29_02-after-cancel.png`
- **Result:** Pass

### TC-30 – Verify double booking is blocked

- **Time:** 03:33 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Used the same room and dates as the confirmed booking in TC-25, tried to book the room again for those dates and clicked Reserve Now.
- **What I saw:** The first booking was confirmed. On the second attempt the page showed the error “This page couldn’t load. Reload to try again, or go back.” No booking confirmation appeared, and no message said the dates were unavailable (BUG-008).
- **Screenshot filename:** `TC-30_01-dates-unavailable.png`, `TC-30_02-second-booking-form-filled.png`, `TC-30_03-second-booking-result.png`
- **Result:** Fail

### TC-31 – Verify contact form submission with valid data

- **Time:** 03:42 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the Contact section (/#contact), filled in all fields with valid dummy data, clicked Submit and observed the result.
- **What I saw:** A success message was displayed: “Thanks for getting in touch Test User!”.
- **Screenshot filename:** `TC-31_01-form-filled.png`, `TC-31_02-success.png`
- **Result:** Pass

### TC-32 – Verify contact form with empty fields

- **Time:** 03:48 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the Contact section (/#contact), left all fields empty, clicked Submit and observed the result.
- **What I saw:**
  - Validation messages were displayed and the form was not submitted. No success message appeared.
  - Messages: Name may not be blank; Email may not be blank; Phone may not be blank and must be between 11 and 21 characters; Subject may not be blank and must be between 5 and 100 characters; Message may not be blank and must be between 20 and 2000 characters.
- **Screenshot filename:** `TC-32_01-empty-form.png`, `TC-32_02-result.png`
- **Result:** Pass

### TC-33 – Verify contact form with invalid email

- **Time:** 03:53 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the Contact section (/#contact), filled in the other fields with valid dummy data, entered `test.user@` as the email, clicked Submit and observed the result.
- **What I saw:** The error message “must be a well-formed email address” was displayed. No success message appeared and the form was not submitted.
- **Screenshot filename:** `TC-33_01-invalid-email.png`, `TC-33_02-result.png`
- **Result:** Pass

### TC-34 – Verify Admin login with valid credentials

- **Time:** 04:08 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the admin login page (/admin), entered the demo credentials, clicked Login and observed the result.
- **What I saw:** The admin dashboard opened at /admin/rooms. The menu showed Rooms, Report, Branding, Messages (5), Front Page and Logout. The Rooms table listed 101 Single (£99), 102 Double (£123), 103 Family (£432) and 104 Double (£12), with Accessible, Price and Room details columns and a Create button. The room data differs from the homepage because the demo site is shared (OBS-001).
- **Screenshot filename:** `TC-34_01-credentials-entered.png`, `TC-34_02-dashboard.png`
- **Result:** Pass

### TC-35 – Verify Admin login with invalid credentials

- **Time:** 04:12 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the admin login page (/admin), entered the username `admin` with an incorrect password, clicked Login and observed the result.
- **What I saw:** The error message “Invalid credentials” was displayed. The login page stayed open and the admin dashboard did not open.
- **Screenshot filename:** `TC-35_01-wrong-password.png`, `TC-35_02-error.png`
- **Result:** Pass

### TC-36 – Verify Admin login with empty fields

- **Time:** Not recorded
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the admin login page (/admin), left both fields empty, clicked Login and observed the result.
- **What I saw:** The error message “Invalid credentials” was displayed. The login page stayed open and the admin dashboard did not open.
- **Screenshot filename:** `TC-36_01-empty-login.png`, `TC-36_02-result.png`
- **Result:** Pass

### TC-37 – Verify Admin Logout

- **Time:** 04:18 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** While logged in as admin, clicked Logout. Then typed /admin/rooms directly in the address bar and observed the result.
- **What I saw:** Clicking Logout navigated to the homepage. Opening /admin/rooms directly redirected to /admin and showed the login page with Username, Password and Login. The admin dashboard was not accessible without logging in.
- **Screenshot filename:** `TC-37_01-logged-in.png`, `TC-37_02-after-logout.png`, `TC-37_03-direct-admin-access.png`
- **Result:** Pass

### TC-38 – Verify responsive layout on mobile width

- **Time:** 04:37 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the homepage in Chrome device mode at 375px width. Checked the navigation menu, room cards, availability form, contact form and footer.
- **What I saw:** The navigation collapsed into a hamburger button, and its links went to the Rooms and Booking sections. The welcome banner, room cards and forms fitted the screen with no overlapping or cut-off content. Room cards appeared in a single column. The Check In and Check Out fields were stacked at full width with the availability button centred. The contact form, footer and menu also displayed correctly. No horizontal scrolling was seen. Testing used Chrome device mode, not a physical phone.
- **Screenshot filename:** `TC-38_01-mobile-home.png`, `TC-38_02-mobile-rooms.png`, `TC-38_03-mobile-forms.png`
- **Result:** Pass

### TC-39 – Verify page title and branding

- **Time:** 04:12 PM, 5 December 2026
- **Browser/OS/device:** Chrome / Windows / Laptop
- **What I did:** Opened the homepage, checked the browser tab title and reviewed the header branding and navigation menu.
- **What I saw:** The tab title was “Restful-booker-platform demo” with a site icon. The header showed “Shady Meadows B&B” at the top left, with the Rooms, Booking, Amenities, Location, Contact and Admin links on the right. The text was clear and not cut off.
- **Screenshot filename:** `TC-39-title-branding.png`
- **Result:** Pass

## 3. API test execution notes

### TC-API-01 – Retrieve all booking IDs

- **Time:** 06:06 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a GET request to `/booking` to retrieve all booking IDs.
- **What I saw:** The API returned 200 OK with a list of booking IDs.
- **Screenshot filename:** `API-01-get-booking-ids.png`
- **Result:** Pass

### TC-API-02 – Retrieve a booking by a valid ID

- **Time:** 06:06 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a GET request using a valid booking ID.
- **What I saw:** The API returned 200 OK with the booking details.
- **Screenshot filename:** `API-02-get-booking-by-id.png`
- **Result:** Pass

### TC-API-03 – Create a booking with valid data

- **Time:** 06:16 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a POST request with valid booking details.
- **What I saw:** The API created the booking and returned booking ID 986 with the booking details.
- **Screenshot filename:** `API-03-create-booking.png`
- **Result:** Pass

### TC-API-04 – Generate an authentication token with valid credentials

- **Time:** 06:07 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a POST request to `/auth` using the demo credentials.
- **What I saw:** The API returned an authentication token.
- **Screenshot filename:** `API-04-create-token.png`
- **Result:** Pass

### TC-API-05 – Update an existing booking using PUT

- **Time:** 06:17 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a PUT request to update an existing booking.
- **What I saw:** The response contained the updated booking details.
- **Screenshot filename:** `API-05-update-booking.png`
- **Result:** Pass

### TC-API-06 – Verify booking details after PUT update

- **Time:** 06:18 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a GET request to retrieve the booking after the PUT update.
- **What I saw:** The returned details did not match the values sent in TC-API-05 (default booking data was returned). The shared API may have reset the record, or a different booking ID was used; retest recommended (API-BUG-006).
- **Screenshot filename:** `API-06-verify-put-update.png`
- **Result:** Fail

### TC-API-07 – Partially update an existing booking using PATCH

- **Time:** 06:18 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a PATCH request to update the firstname and additionalneeds fields.
- **What I saw:** The API returned the updated field values and kept the other booking details.
- **Screenshot filename:** `API-07-partial-update.png`
- **Result:** Pass

### TC-API-08 – Delete an existing booking

- **Time:** 06:19 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a DELETE request for the test booking with authentication configured.
- **What I saw:** The API returned 201 Created (API-BUG-005).
- **Screenshot filename:** `API-08-delete-booking.png`
- **Result:** Pass

### TC-API-09 – Verify a deleted booking cannot be retrieved

- **Time:** 06:20 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a GET request using the booking ID deleted in TC-API-08.
- **What I saw:** The API returned 404 Not Found.
- **Screenshot filename:** `API-09-verify-deleted-booking.png`
- **Result:** Pass

### TC-API-10 – Retrieve a booking using a non-existent ID

- **Time:** 06:10 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a GET request using the non-existent booking ID 999999999.
- **What I saw:** The API returned 404 Not Found.
- **Screenshot filename:** `API-10-invalid-booking-id.png`
- **Result:** Pass

### TC-API-11 – Create a booking with totalprice omitted

- **Time:** 06:10 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a POST request with otherwise valid booking details but without the `totalprice` field. Repeated the request twice.
- **What I saw:** The API returned 500 Internal Server Error on both attempts (API-BUG-001).
- **Screenshot filename:** `API-11-missing-totalprice-500.png`
- **Result:** Fail

### TC-API-12 – Create a booking with checkout date before check-in date

- **Time:** 06:30 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a POST request to `/booking` with a checkout date earlier than the check-in date.
- **What I saw:** The API accepted the request, returned 200 OK and created booking ID 3767 despite the invalid date range (API-BUG-003).
- **Screenshot filename:** `API-12-invalid-date-range.png`
- **Result:** Fail

### TC-API-13 – Create a booking with an invalid data type for totalprice

- **Time:** 06:36 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a POST request to `/booking` with `totalprice` as a string (“one hundred”) instead of a number.
- **What I saw:** The API accepted the request and created booking ID 1455. The response returned `totalprice` as null instead of rejecting the invalid data type (API-BUG-002).
- **Screenshot filename:** `API-13-invalid-totalprice-type.png`
- **Result:** Fail

### TC-API-14 – Request a booking using a malformed booking ID

- **Time:** 06:44 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a GET request using a non-numeric booking ID.
- **What I saw:** The API returned 404 Not Found.
- **Screenshot filename:** `API-14-malformed-booking-id.png`
- **Result:** Pass

### TC-API-15 – Attempt to update a booking without authentication

- **Time:** 06:57 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a PUT request to update booking ID 1129 without Authorization.
- **What I saw:** The API returned 403 Forbidden.
- **Screenshot filename:** `API-15-update-without-auth.png`
- **Result:** Pass

### TC-API-16 – Verify API rejects a booking when checkout date is earlier than check-in date (repeat run)

- **Time:** 08:55 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Sent a POST request with a checkout date earlier than the check-in date (repeat of TC-API-12 with different dates).
- **What I saw:** The API accepted the invalid dates and returned booking ID 1467 (API-BUG-003).
- **Screenshot filename:** `API-16-Invalid-Booking-Date.png`
- **Result:** Fail

### TC-API-17 – Create a booking with dates that overlap an existing booking

- **Time:** 08:55 PM, 5 December 2026
- **Browser/OS/device:** Postman / Windows / Laptop
- **What I did:** Created an initial booking with check-in 10 December 2026 and checkout 12 December 2026, then sent a second booking with overlapping dates: check-in 11 December 2026 and checkout 13 December 2026.
- **What I saw:** The API accepted both bookings and returned booking IDs 2395 and 3751 (API-BUG-004).
- **Screenshot filename:** `API-17-Overlapping-Booking.png`
- **Result:** Fail

## 4. Database testing notes

- Created and tested the `algohire_qa` database with five tables: rooms, guests, bookings, payments and messages. Verified the record counts: 7 rooms, 8 guests, 11 bookings, 9 payments and 4 messages (39 records in total).
- Ran the required SQL queries to review booking and room information, identify guests with multiple bookings, check room availability for the specified dates and calculate booked nights for March 2026.
- Ran data-quality checks for duplicate room numbers, invalid or missing prices, malformed email addresses and missing phone numbers. The audit found duplicate room number 101, price-data issues, malformed email data and missing phone numbers.
- The duplicate payment audit (Query 5.8) found two captured charges of 7500 for booking ID 2 (payment IDs 2 and 3), reported as DATA-BUG-001.
