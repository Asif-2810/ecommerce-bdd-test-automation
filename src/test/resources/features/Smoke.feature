Feature: Flipkart Smoke validations
  Background:
    Given User launches the Flip Kart Website

  @Smoke
  Scenario: 01 - Verify Flipkart homepage opens
    When user validates "homepage"
    Then the validation should pass

  @Smoke
  Scenario: 02 - Verify homepage title is present
    When user validates "homepage title"
    Then the validation should pass

  @Smoke
  Scenario: 03 - Verify Flipkart URL is correct
    When user validates "homepage url"
    Then the validation should pass

  @Smoke
  Scenario: 04 - Verify search field is available
    When user validates "search box"
    Then the validation should pass

  @Smoke
  Scenario: 05 - Verify Flipkart logo is visible
    When user validates "logo"
    Then the validation should pass

  @Smoke
  Scenario: 06 - Verify header area is available
    When user validates "header"
    Then the validation should pass

  @Smoke
  Scenario: 07 - Verify navigation links are available
    When user validates "navigation"
    Then the validation should pass

  @Smoke
  Scenario: 08 - Verify category navigation is available
    When user validates "category navigation"
    Then the validation should pass

  @Smoke
  Scenario: 09 - Verify cart entry is visible
    When user validates "cart entry"
    Then the validation should pass

  @Smoke
  Scenario: 10 - Verify footer area is available
    When user validates "footer"
    Then the validation should pass

  @Smoke
  Scenario: 11 - Verify homepage has a document title
    When user validates "homepage title"
    Then the validation should pass

  @Smoke
  Scenario: 12 - Verify primary navigation is present
    When user validates "menu"
    Then the validation should pass

  @Smoke
  Scenario: 13 - Verify product content area is available
    When user validates "product content"
    Then the validation should pass

  @Smoke @DemoFailure
  Scenario: 14 - Demo failure - invalid homepage title expectation
    When user validates "demo failure"
    Then the controlled demo failure should be reported

  @Smoke @DemoFailure
  Scenario: 15 - Demo failure - missing critical homepage element
    When user validates "demo failure"
    Then the controlled demo failure should be reported
