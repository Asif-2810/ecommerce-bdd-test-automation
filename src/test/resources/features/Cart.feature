Feature: Flipkart Cart validations
  Background:
    Given User launches the Flip Kart Website

  @Cart
  Scenario: 01 - Verify cart entry is visible on homepage
    When user validates "cart"
    Then the validation should pass

  @Cart
  Scenario: 02 - Verify cart navigation entry can be located
    When user validates "cart entry"
    Then the validation should pass

  @Cart
  Scenario: 03 - Verify cart label can be inspected
    When user validates "cart"
    Then the validation should pass

  @Cart
  Scenario: 04 - Verify header exposes cart entry
    When user validates "header"
    Then the validation should pass

  @Cart
  Scenario: 05 - Verify cart entry is available after homepage load
    When user validates "cart"
    Then the validation should pass

  @Cart
  Scenario: 06 - Verify product links can be inspected before adding to cart
    When user validates "product"
    Then the validation should pass

  @Cart
  Scenario: 07 - Verify product area is available for cart flow
    When user validates "product"
    Then the validation should pass

  @Cart
  Scenario: 08 - Verify navigation links remain available for cart flow
    When user validates "navigation"
    Then the validation should pass

  @Cart
  Scenario: 09 - Verify cart page entry point is present
    When user validates "cart"
    Then the validation should pass

  @Cart
  Scenario: 10 - Verify page title is available before cart flow
    When user validates "homepage title"
    Then the validation should pass

  @Cart
  Scenario: 11 - Verify Flipkart homepage is loaded before cart flow
    When user validates "homepage"
    Then the validation should pass

  @Cart
  Scenario: 12 - Verify search field is available to find cart products
    When user validates "search"
    Then the validation should pass

  @Cart
  Scenario: 13 - Verify cart-related header area can be inspected
    When user validates "header"
    Then the validation should pass

  @Cart @DemoFailure
  Scenario: 14 - Demo failure - controlled cart assertion A
    When user validates "demo failure"
    Then the controlled demo failure should be reported

  @Cart @DemoFailure
  Scenario: 15 - Demo failure - controlled cart assertion B
    When user validates "demo failure"
    Then the controlled demo failure should be reported
