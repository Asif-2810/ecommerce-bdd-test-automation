Feature: Flipkart Search validations
  Background:
    Given User launches the Flip Kart Website

  @Search
  Scenario: 01 - Verify search field is displayed
    When user validates "search box"
    Then the validation should pass

  @Search
  Scenario: 02 - Verify search field accepts text
    When user validates "search box"
    Then the validation should pass

  @Search
  Scenario: 03 - Verify search suggestions area can be checked
    When user validates "search suggestion"
    Then the validation should pass

  @Search
  Scenario: 04 - Verify search control is in the header
    When user validates "header search"
    Then the validation should pass

  @Search
  Scenario: 05 - Verify search page route after searching laptop
    When user validates "product content"
    Then the validation should pass

  @Search
  Scenario: 06 - Verify search page route after searching mobile
    When user validates "product content"
    Then the validation should pass

  @Search
  Scenario: 07 - Verify search page route after searching headphones
    When user validates "product content"
    Then the validation should pass

  @Search
  Scenario: 08 - Verify search page route after searching keyboard
    When user validates "product content"
    Then the validation should pass

  @Search
  Scenario: 09 - Verify search results content area
    When user validates "product content"
    Then the validation should pass

  @Search
  Scenario: 10 - Verify search page title is available
    When user validates "homepage title"
    Then the validation should pass

  @Search
  Scenario: 11 - Verify search page URL belongs to Flipkart
    When user validates "homepage url"
    Then the validation should pass

  @Search
  Scenario: 12 - Verify search results can be inspected
    When user validates "product"
    Then the validation should pass

  @Search
  Scenario: 13 - Verify search field remains available on homepage
    When user validates "search"
    Then the validation should pass

  @Search @DemoFailure
  Scenario: 14 - Demo failure - controlled search assertion A
    When user validates "demo failure"
    Then the controlled demo failure should be reported

  @Search @DemoFailure
  Scenario: 15 - Demo failure - controlled search assertion B
    When user validates "demo failure"
    Then the controlled demo failure should be reported
