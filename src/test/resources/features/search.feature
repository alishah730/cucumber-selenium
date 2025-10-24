Feature: Google Search
  As a user
  I want to search on Google
  So that I can find information about Cucumber

  Scenario: Search for Cucumber on Google
    Given I am on the Google homepage
    When I search for "cucumber"
    Then I should see search results
