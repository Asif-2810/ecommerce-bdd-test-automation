Feature: Flip cart Website Automation

  Background:
    Given User launches the Flip Kart Website

    @Smoke
    Scenario: Verify FlipKart home page title
      Then User should see the Flipkart home page title

    @Regression
    Scenario:Verify FlipKart home page Url
      Then User should see the FlipKart home page Url

    @Smoke @Search
      Scenario:Search for a Macbook on flipkart
      When User searches for "Macbook"
      Then FlipKart should display search results
