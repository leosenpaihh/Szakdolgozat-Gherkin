# Csoport: 117
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html

Feature: Data Subtotals Management

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And more than one range of data is inserted in one sheet for Subtotals

  Scenario: Delete subtotals on different subtotal ranges in one sheet
    Given a cell range is selected that you want to calculate subtotals for
    When the user clicks 'Data -) Subtotals' and performs subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When another cell range is selected and subtotal is performed on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When the user repeats the subtotal operation on each data range
    And one range is selected
    And the 'Delete' button on the 'Subtotals' dialog is used to delete subtotal on this range
    Then the subtotal result is deleted correctly
    When the 'Delete' button on the 'Subtotals' dialog is used to delete subtotal on each data range
    Then the subtotal result is deleted one by one
    And the layered button bar on the left side disappears at last

  Scenario: Do subtotals on multiple ranges
    Given the following data is inserted in the sheet:
      | Level Code | No. | Team Name |
      | BS 20      | 4   | B Elle    |
      | BS 20      | 6   | C Sweet   |
      | BS 20      | 2   | A Chcomic |
      | CS 30      | 5   | A Ally    |
      | MS 10      | 1   | A Joker   |
      | MS 10      | 3   | B Kevin   |
    When a cell range is selected that you want to calculate subtotals for
    And the user clicks 'Data-) Subtotals' and performs subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When another cell range is selected
    And the subtotal operation is repeated
    Then the subtotal result is displayed in hierarchy according to the option specified
    When the layered bar on the left side is checked
    Then it is shown correctly
