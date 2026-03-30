# 🧪 Automated Website Testing Project

## What Is This?

This project automatically checks that a website works correctly — like having a robot tester that clicks buttons, fills in forms, and makes sure everything behaves as expected. Instead of a person manually testing the website every time, these tests run automatically and report back whether everything is working or not.

The website being tested is **[UI Testing Playground](http://www.uitestingplayground.com)** — a practice site used to verify that our automated tests work properly.

---

## What Does It Test?

The project contains **14 automated checks** across 6 areas of the website:

| Area | What It Checks |
|------|---------------|
| 🔔 **Alerts** | Pop-up messages (alerts, confirmations, and prompts) appear and behave correctly |
| ⏳ **Client Side Delay** | A button triggers a loading process and the result eventually appears on screen |
| 📊 **Dynamic Table** | A table of data displays correctly and the values shown match what's expected |
| 📁 **File Upload** | The file upload area is visible and a file can be successfully uploaded |
| 👤 **Sample App Login** | Users can log in with correct credentials, get rejected with wrong ones, and log out |
| 🔮 **Shadow DOM** | A special component generates unique ID codes and can copy them to the clipboard |

---

## How Are the Tests Organised?

Think of it like a recipe book:

- **Feature files** (`.feature`) — These are written in plain English and describe *what* should happen (e.g., "When I click the login button, I should see a welcome message")
- **Step definition files** (`.spec.cy.js`) — These are the behind-the-scenes instructions that tell the computer *how* to carry out each step
- **Page files** (`pages/`) — These hold the specific details about where to find buttons, forms, and other elements on each page

---

## How to Run the Tests

### What You Need First

Before running the tests, make sure you have the following installed on your computer:
- **Node.js** (a free tool — download from [nodejs.org](https://nodejs.org))

### Step 1 — Install the project

Open a terminal (Command Prompt on Windows, Terminal on Mac) in this folder and type:

```
npm install
```

This downloads everything the project needs to run. You only need to do this once.

### Step 2 — Run the tests

```
npm test
```

This will open a browser in the background, visit the website, and run all 14 checks automatically.

---

## Understanding the Results

After the tests finish, you'll see a summary like this:

```
✅ clientSideDelay.feature    2/2 passed
✅ dynamicTable.feature       1/1 passed
✅ fileUpload.feature         2/2 passed
✅ sampleApp.feature          4/4 passed
✅ shadowDom.feature          4/4 passed
✅ tests.feature (Alerts)     1/1 passed

All 14 tests passed! 🎉
```

- ✅ **Green / passing** — Everything is working as expected
- ❌ **Red / failing** — Something on the website isn't behaving correctly and needs attention

Detailed reports are also saved automatically in the `reports/` folder:
- `reports/html/results.html` — Open this in a browser for a visual report
- `reports/json/results.json` — A data file used by other tools

---

## Project Structure (At a Glance)

```
📁 cypress/
   📁 e2e/              ← Test scenarios written in plain English
   📁 pages/            ← Instructions for interacting with each page
   📁 fixtures/         ← Sample files used during testing
   📁 support/          ← Shared setup used by all tests
📄 cypress.config.js    ← Main configuration settings
📄 package.json         ← Project details and dependencies
📁 reports/             ← Test results saved here after each run
```

---

## Need Help?

If a test fails, it usually means one of two things:
1. **The website changed** — A button was renamed or moved
2. **There's a bug** — Something on the website stopped working correctly

In either case, the test report will show exactly which check failed and what was expected vs. what actually happened, making it easy to investigate.
