# Cluster: 117
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Data Subtotals Management

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And more than one range of data is inserted in one sheet for subtotals

  Scenario Outline: Delete subtotals on different subtotal ranges
    Given I select a cell range that I want to calculate subtotals for
    When I click 'Data - Subtotals' and do subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    And I select another cell range and do subtotal on it
    And I repeat to do subtotal on each data range
    Given I select one range
    When I use the 'Delete' button on 'Subtotals' dialog to delete subtotal on this range
    Then the subtotal result will be deleted correctly
    When I use the 'Delete' button on 'Subtotals' dialog to delete subtotal on each data range
    Then the subtotal result will be deleted one by one
    And the layered button bar on the left side will disappear at last

  Scenario Outline: Do subtotals on multiple ranges
    Given I select a cell range that I want to calculate subtotals for
    When I click 'Data - Subtotals' and do subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    Given I select another cell range
    When I repeat the subtotal process
    Then the subtotal result is displayed in hierarchy according to the option specified
    And I check the layered bar on the left side
    Then it is shown correctly

  Examples:
    | Scenario                               |
    | Delete subtotals on different ranges   |
    | Do subtotals on multiple ranges        |