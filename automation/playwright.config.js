const { defineConfig } = require('@playwright/test');

module.exports = defineConfig({
    testDir: './tests',

    use: {
        screenshot: 'only-on-failure',
    },

    reporter: 'list',
});