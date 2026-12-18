# Cluster: 117
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
Feature: Delete Subtotals on Different Ranges in One Sheet

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And more than one range of data is inserted in one sheet for subtotals

  Scenario: Deleting subtotals from different cell ranges
    When I select a cell range that I want to calculate subtotals for
    Then the contents in the first row will be regarded as column labels
    When I click 'Data - Subtotals' and do subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When I select another cell range and do subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When I repeat this process to do subtotal on each data range
    When I select one range
    When I use the 'Delete' button on 'Subtotals' dialog to delete subtotal on this range
    Then the subtotal result will be deleted correctly
    When I use the 'Delete' button on 'Subtotals' dialog to delete subtotal on each data range
    Then the subtotal result will be deleted one by one
    And the layered button bar on the left side will disappear at last

# Source: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
Feature: Subtotals on Multiple Ranges

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And multiple ranges of data are inserted in one sheet for Subtotals

  Scenario: Subtotals for the first range
    Given the following data is present:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    When I select a cell range for the first subtotal
    And I click 'Data' -> 'Subtotals'
    Then the subtotal result is displayed in hierarchy according to the specified option
    And I check the layered bar on the left side
    Then it is shown correctly

  Scenario: Subtotals for the second range
    Given I select another cell range
    When I repeat the subtotal process
    Then the subtotal result is displayed in hierarchy according to the specified option
    And I check the layered bar on the left side
    Then it is shown correctly

