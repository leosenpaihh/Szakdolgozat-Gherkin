# Cluster: 117
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
Feature: Delete Subtotals on different subtotal ranges in one sheet
  Scenario: Delete subtotals on different subtotal ranges in one sheet
    Given the application is launched
    And a new spreadsheet document is created
    And more than one range of data is inserted in one sheet for Subtotals
    When a cell range that you want to calculate subtotals for is selected
    And Data - Subtotals is clicked and subtotal is done on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When another cell range is selected and subtotal is done on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When subtotal is done on each data range by repeating step 2
    And one range is selected
    And the Delete button on the Subtotals dialog is used to delete subtotal on this range
    Then the subtotal result is deleted correctly
    When the Delete button on the Subtotals dialog is used to delete subtotal on each data range
    Then the subtotal result is deleted one by one
    And the layered button bar on left side disappears at last

# Source: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html
Feature: Data Subtotals on Multiple Ranges

Scenario: Do Subtotals on multiple ranges
  Given I launch the application
  And I create a new spreadsheet document
  And I insert more than one range of data in one sheet for Subtotals with the following data:
    | Level Code | No. | Team Name |
    | BS         | 20  | 4 B Elle  |
    | BS         | 20  | 6 C Sweet |
    | BS         | 20  | 2 A Chcomic |
    | CS         | 30  | 5 A Ally  |
    | MS         | 10  | 1 A Joker |
    | MS         | 10  | 3 B Kevin |
  When I select a cell range that I want to calculate subtotals for
  Then the contents in the first row will be regarded as column labels
  When I click 'Data -> Subtotals' and do subtotal on it
  Then the subtotal result is displayed in hierarchy according to the option specified
  When I select another cell range
  And I repeat step 2
  Then the subtotal result is displayed in hierarchy according to the option specified
  When I check the layered bar on the left side
  Then it is shown correctly

