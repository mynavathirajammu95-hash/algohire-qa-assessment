const { test, expect } = require('@playwright/test');

test('TC-UI-01: Verify Single Room details', async ({ page }) => {
    await page.goto('https://automationintesting.online/');

    const bookNow = page.getByText('Book now', { exact: true }).first();
    await expect(bookNow).toBeVisible();
    await bookNow.click();

    await expect(
        page.getByRole('heading', { name: 'Single Room' }).first()
    ).toBeVisible();

    await expect(page.getByText('£100', { exact: true }).first())
        .toBeVisible();

    await expect(
        page.getByRole('button', { name: 'Reserve Now' })
    ).toBeVisible();
});


test('TC-UI-02: Verify booking panel opens after Reserve Now', async ({ page }) => {
    await page.goto('https://automationintesting.online/');

    await page.getByText('Book now', { exact: true }).first().click();

    const reserveNow = page.getByRole('button', { name: 'Reserve Now' });
    await expect(reserveNow).toBeVisible();
    await reserveNow.click();

    await expect(
        page.getByRole('button', { name: 'Cancel' })
    ).toBeVisible();
});


test('TC-UI-03: Inspect booking form fields', async ({ page }) => {
    await page.goto('https://automationintesting.online/');

    await page.getByText('Book now', { exact: true }).first().click();

    await page.getByRole('button', { name: 'Reserve Now' }).click();

    const fields = await page.locator('input, textarea, select').evaluateAll(elements =>
        elements.map(element => ({
            tag: element.tagName,
            type: element.getAttribute('type'),
            name: element.getAttribute('name'),
            placeholder: element.getAttribute('placeholder'),
            ariaLabel: element.getAttribute('aria-label')
        }))
    );

    console.log('Booking form fields:', JSON.stringify(fields, null, 2));
});

test('TC-UI-04: Verify required-field validation', async ({ page }) => {
    await page.goto('https://automationintesting.online/');

    await page.getByText('Book now', { exact: true }).first().click();

    const reserveNow = page.getByRole('button', { name: 'Reserve Now' });
    await reserveNow.click();
    await reserveNow.click();

    await expect(
        page.getByText('Firstname should not be blank')
    ).toBeVisible();

    await expect(
        page.getByText('Lastname should not be blank')
    ).toBeVisible();
});

function uniqueDates() {
  const start = new Date('2027-03-01');
  start.setDate(start.getDate() + Math.floor(Math.random() * 300));
  const end = new Date(start);
  end.setDate(start.getDate() + 1);
  const fmt = (d) => d.toISOString().slice(0, 10);
  return { checkin: fmt(start), checkout: fmt(end) };
}

test('TC-UI-05: Verify booking confirmation with valid details', async ({ page }) => {
  const { checkin, checkout } = uniqueDates();
  console.log(`TEST DATES: ${checkin} to ${checkout}`);

  await page.goto(
    `https://automationintesting.online/reservation/1?checkin=${checkin}&checkout=${checkout}`
  );

  // Open the guest details form
  await page.getByRole('button', { name: 'Reserve Now' }).click();

  // Fill the guest details
  await page.getByPlaceholder('Firstname').fill('Test');
  await page.getByPlaceholder('Lastname').fill('User');
  await page.getByPlaceholder('Email').fill('test.user@example.com');
  await page.getByPlaceholder('Phone').fill('01234567890');

  // Submit once and capture the booking response
  const [response] = await Promise.all([
    page.waitForResponse(
      (r) => r.url().includes('/ui-api/booking') && r.request().method() === 'POST'
    ),
    page.getByRole('button', { name: 'Reserve Now' }).click(),
  ]);

  const body = await response.json();
  console.log('BOOKING REQUEST BODY:', response.request().postData());
  console.log('BOOKING RESPONSE STATUS:', response.status());
  console.log('BOOKING RESPONSE BODY:', JSON.stringify(body));

  // API checks
  expect(response.status()).toBe(201);
  expect(body.roomid).toBe(1);
  expect(body.bookingdates).toEqual({ checkin, checkout });
  expect(body.bookingid).toBeGreaterThan(0);

  // UI checks
  await expect(page.getByText('Booking Confirmed')).toBeVisible();
  await expect(page.getByText(`${checkin} - ${checkout}`)).toBeVisible();
});