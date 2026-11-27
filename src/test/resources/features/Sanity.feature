Feature: Flipkart Sanity validations
  Background:
    Given User launches the Flip Kart Website

  @Sanity
  Scenario: 01 - Verify homepage can be loaded after direct navigation
    When user validates "homepage"
    Then the validation should pass

  @Sanity
  Scenario: 02 - Verify search control is visible
    When user validates "search box"
    Then the validation should pass

  @Sanity
  Scenario: 03 - Verify header renders
    When user validates "header"
    Then the validation should pass

  @Sanity
  Scenario: 04 - Verify logo renders
    When user validates "logo"
    Then the validation should pass

  @Sanity
  Scenario: 05 - Verify navigation is usable
    When user validates "navigation"
    Then the validation should pass

  @Sanity
  Scenario: 06 - Verify category links exist
    When user validates "category"
    Then the validation should pass

  @Sanity
  Scenario: 07 - Verify cart entry point exists
    When user validates "cart"
    Then the validation should pass

  @Sanity
  Scenario: 08 - Verify wishlist entry point exists
    When user validates "wishlist"
    Then the validation should pass

  @Sanity
  Scenario: 09 - Verify footer renders
    When user validates "footer"
    Then the validation should pass

  @Sanity
  Scenario: 10 - Verify product area is available
    When user validates "product"
    Then the validation should pass

  @Sanity
  Scenario: 11 - Verify filter labels are available when present
    When user validates "filter"
    Then the validation should pass

  @Sanity
  Scenario: 12 - Verify sorting controls are available when present
    When user validates "sort"
    Then the validation should pass

  @Sanity
  Scenario: 13 - Verify page title is not empty
    When user validates "homepage title"
    Then the validation should pass

  @Sanity @DemoFailure
  Scenario: 14 - Demo failure - controlled sanity assertion A
    When user validates "demo failure"
    Then the controlled demo failure should be reported

  @Sanity @DemoFailure
  Scenario: 15 - Demo failure - controlled sanity assertion B
    When user validates "demo failure"
    Then the controlled demo failure should be reported
