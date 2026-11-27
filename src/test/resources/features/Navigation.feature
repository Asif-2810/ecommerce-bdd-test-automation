Feature: Flipkart Navigation validations
  Background:
    Given User launches the Flip Kart Website

  @Navigation
  Scenario: 01 - Verify top navigation links are present
    When user validates "navigation"
    Then the validation should pass

  @Navigation
  Scenario: 02 - Verify category navigation is available
    When user validates "category"
    Then the validation should pass

  @Navigation
  Scenario: 03 - Verify menu links are available
    When user validates "menu"
    Then the validation should pass

  @Navigation
  Scenario: 04 - Verify header navigation region is visible
    When user validates "header"
    Then the validation should pass

  @Navigation
  Scenario: 05 - Verify Flipkart logo is visible for home navigation
    When user validates "logo"
    Then the validation should pass

  @Navigation
  Scenario: 06 - Verify footer navigation region is available
    When user validates "footer"
    Then the validation should pass

  @Navigation
  Scenario: 07 - Verify page contains navigable links
    When user validates "navigation"
    Then the validation should pass

  @Navigation
  Scenario: 08 - Verify product links are available
    When user validates "product"
    Then the validation should pass

  @Navigation
  Scenario: 09 - Verify cart navigation entry is available
    When user validates "cart"
    Then the validation should pass

  @Navigation
  Scenario: 10 - Verify wishlist navigation entry can be inspected
    When user validates "wishlist"
    Then the validation should pass

  @Navigation
  Scenario: 11 - Verify search navigation entry is available
    When user validates "search"
    Then the validation should pass

  @Navigation
  Scenario: 12 - Verify homepage URL after direct navigation
    When user validates "homepage url"
    Then the validation should pass

  @Navigation
  Scenario: 13 - Verify navigation page title is present
    When user validates "homepage title"
    Then the validation should pass

  @Navigation @DemoFailure
  Scenario: 14 - Demo failure - controlled navigation assertion A
    When user validates "demo failure"
    Then the controlled demo failure should be reported

  @Navigation @DemoFailure
  Scenario: 15 - Demo failure - controlled navigation assertion B
    When user validates "demo failure"
    Then the controlled demo failure should be reported
