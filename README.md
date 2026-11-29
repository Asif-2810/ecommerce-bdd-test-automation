# E-Commerce Test Automation Framework

A professional UI Test Automation Framework built using **Java, Selenium WebDriver, Cucumber BDD, TestNG and Page Object Model (POM)**.

## Project Overview

This project automates key e-commerce application functionalities using Selenium WebDriver and Cucumber BDD. It follows the Page Object Model design pattern to maintain reusable, scalable and maintainable automation code.

## Technology Stack

- Java 17
- Selenium WebDriver 4.25.0
- Cucumber 7.20.1
- TestNG 7.10.2
- Maven
- Page Object Model (POM)
- Git and GitHub

## Framework Features

- BDD-based test automation using Gherkin.
- Page Object Model architecture.
- Reusable page classes and methods.
- Cucumber Hooks for browser setup and teardown.
- Screenshot capture for failed scenarios.
- Smoke, Sanity and Regression test coverage.
- Maven-based test execution.

## Project Structure

```text
ecommerce-bdd-test-automation/
├── src/
│   ├── main/java/driverSetup/
│   │   └── DriverFactory.java
│   └── test/
│       ├── java/
│       │   ├── hooks/
│       │   ├── pom/
│       │   ├── runner/
│       │   └── stepDef/
│       └── resources/features/
├── .gitignore
├── pom.xml
└── README.md
```

## Automated Modules

- Login
- Search
- Product Details
- Cart
- Navigation
- Filters
- Sorting
- Wishlist
- Header and Footer

## Test Execution

Run the framework using Maven:

```bash
mvn clean test
```

Alternatively, execute `TestRunner.java` from IntelliJ IDEA.

## Test Execution Summary

| Execution Result | Count |
|---|---:|
| Total Scenarios | 81 |
| Passed | 76 |
| Failed | 5 |
| Pass Percentage | 93.83% |

*Execution results are from the recorded test run. Failed scenarios are retained transparently for debugging and test evidence.*
**Known Application Issues:** The 5 failed scenarios are known application issues identified during test execution. These failures are documented for transparency and further investigation.
## Test Evidence

Execution reports and scenario screenshots are available in the `docs/test-evidence/` directory for reference and debugging.

## Author

**Asif Shaikh**

QA Automation Engineer

**Skills:** Selenium WebDriver | Java | Cucumber BDD | TestNG | Maven | Page Object Model (POM) | Git & GitHub

---

If you find this project useful, feel free to explore the repository and provide feedback.
