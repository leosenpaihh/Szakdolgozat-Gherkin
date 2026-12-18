# Csoport: 117
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html

Feature: Data Subtotals Functionality

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And more than one range of data is inserted in one sheet for Subtotals

  Scenario: Delete Subtotals on different subtotal ranges in one sheet
    Given a cell range is selected to calculate subtotals
    When the user clicks 'Data -) Subtotals' and does subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    Given another cell range is selected
    When the user does subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    Given multiple data ranges have subtotals calculated
    When a range is selected
    And the user uses 'Delete' button on 'Subtotals' dialog to delete subtotal on this range
    Then the subtotal result will be deleted correctly
    When the user uses 'Delete' button on 'Subtotals' dialog to delete subtotal on each data range
    Then the subtotal results will be deleted one by one
    And the layered button bar on the left side will disappear at last

  Scenario: Do Subtotals on multiple ranges
    Given a cell range is selected to calculate subtotals
    When the user clicks 'Data-) Subtotals' and does subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    Given another cell range is selected
    When the user repeats the subtotal action
    Then the subtotal result is displayed in hierarchy according to the option specified
    When checking the layered bar on the left side
    Then it is shown correctly
