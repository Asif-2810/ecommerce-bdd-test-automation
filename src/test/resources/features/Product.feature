Feature: Flipkart Product validations
  Background:
    Given User launches the Flip Kart Website

  @Product
  Scenario: 01 - Verify product content region is available
    When user validates "product"
    Then the validation should pass

  @Product
  Scenario: 02 - Verify product title region can be inspected
    When user validates "product"
    Then the validation should pass

  @Product
  Scenario: 03 - Verify product detail content is available
    When user validates "product"
    Then the validation should pass

  @Product
  Scenario: 04 - Verify product image elements can be inspected
    When user validates "product"
    Then the validation should pass

  @Product
  Scenario: 05 - Verify product page title is available
    When user validates "homepage title"
    Then the validation should pass

  @Product
  Scenario: 06 - Verify product page URL belongs to Flipkart
    When user validates "homepage url"
    Then the validation should pass

  @Product
  Scenario: 07 - Verify product listing links are available
    When user validates "navigation"
    Then the validation should pass

  @Product
  Scenario: 08 - Verify price or filter labels can be inspected
    When user validates "price"
    Then the validation should pass

  @Product
  Scenario: 09 - Verify brand filter labels can be inspected
    When user validates "brand"
    Then the validation should pass

  @Product
  Scenario: 10 - Verify sort controls can be inspected
    When user validates "sort"
    Then the validation should pass

  @Product
  Scenario: 11 - Verify product area after homepage load
    When user validates "product"
    Then the validation should pass

  @Product
  Scenario: 12 - Verify navigation to product categories is available
    When user validates "category"
    Then the validation should pass

  @Product
  Scenario: 13 - Verify product links are available for inspection
    When user validates "navigation"
    Then the validation should pass

  @Product @DemoFailure
  Scenario: 14 - Demo failure - controlled product assertion A
    When user validates "demo failure"
    Then the controlled demo failure should be reported

  @Product @DemoFailure
  Scenario: 15 - Demo failure - controlled product assertion B
    When user validates "demo failure"
    Then the controlled demo failure should be reported
