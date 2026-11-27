# AutomationExercise_BDD_Automation

Java 17 + Selenium 4.25 + Cucumber 7.20 + TestNG BDD starter.

## Included
- Existing `HomePage` and `SearchResultsPage` retained and improved.
- 10 additional Page Object classes under `src/test/java/pom`.
- 6 feature files with 15 scenarios each (90 unique scenarios).
- Tags: `@Smoke`, `@Sanity`, `@Search`, `@Product`, `@Cart`, `@Navigation`.
- Exactly 2 controlled demo-failure scenarios per category, tagged `@DemoFailure`.
- `CoreHooks` captures screenshots on failed scenarios, attaches them to the Cucumber report, and writes PNGs to `target/screenshots/`.

## Run
Default TestRunner excludes controlled demo failures:
```bash
mvn test
```
Run one category including its 2 demo failures:
```bash
mvn test -Dcucumber.filter.tags="@Smoke"
mvn test -Dcucumber.filter.tags="@Sanity"
mvn test -Dcucumber.filter.tags="@Search"
mvn test -Dcucumber.filter.tags="@Product"
mvn test -Dcucumber.filter.tags="@Cart"
mvn test -Dcucumber.filter.tags="@Navigation"
```
Run only intentional screenshot demonstrations:
```bash
mvn test -Dcucumber.filter.tags="@DemoFailure"
```
Run only passing scenarios:
```bash
mvn test -Dcucumber.filter.tags="not @DemoFailure"
```

Reports:
- `target/cucumber-reports/cucumber.html`
- `target/cucumber-reports/cucumber.json`
- `target/screenshots/*.png` (created when a scenario fails)

## Notes
- Demo failures are deliberate assertion failures to demonstrate screenshot/report handling; they are not claims of Flipkart defects.
- Flipkart UI, anti-bot checks, login prompts, product availability, and selectors can change. The suite uses conservative visibility checks and must be run against the live site to validate current behavior.
- The 90 scenarios are organized by test category; many are UI smoke/availability checks, not 90 fully independent end-to-end purchase workflows. Do not use real checkout or payment in automation.
