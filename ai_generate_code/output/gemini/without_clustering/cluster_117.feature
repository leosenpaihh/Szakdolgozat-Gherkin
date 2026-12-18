# Cluster: 117
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
Feature: Data Subtotals Delete Subtotals on different subtotal ranges in one sheet

  Background:
    Given I launch the application
    And I create a new spreadsheet document
    And I insert more than one range of data in the sheet

  Scenario: Delete subtotals on different data ranges
    Given I select a cell range
    When I click Data Subtotals
    And I apply subtotal settings to the range
    Then the subtotal result is displayed in hierarchy
    And I select another cell range
    And I apply subtotal settings to the new range
    Then the subtotal result is displayed in hierarchy
    And I repeat the subtotal process for each data range
    When I select one range
    And I use the Delete button on the Subtotals dialog
    Then the subtotal result for that range is deleted
    And I use the Delete button on the Subtotals dialog for each remaining data range
    Then the subtotal results are deleted one by one
    And the layered button bar on the left side disappears at last

# Source: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
Feature: Data Subtotals on multiple ranges

  Scenario: Calculate subtotals for multiple ranges in a spreadsheet
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted into the sheet:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |
    When I select the first cell range for subtotal calculation
    And I navigate to Data then Subtotals and apply the subtotal settings
    Then the subtotal result is displayed in hierarchy according to the options specified
    When I select another cell range
    And I apply the subtotal settings
    Then the subtotal result for the second range is displayed in hierarchy according to the options specified
    And the layered bar on the left side is shown correctly

