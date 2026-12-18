# Csoport: 117
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html

Feature: Data Subtotals

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario: Delete subtotals on different subtotal ranges in one sheet
    Given more than one range of data is inserted in one sheet for subtotals
    When a cell range is selected for subtotal calculation with the first row as column labels
    And "Data - Subtotals" is clicked and subtotal is applied
    Then the subtotal result is displayed in hierarchy according to the specified option
    When another cell range is selected and subtotal is applied
    Then the subtotal result is displayed in hierarchy according to the specified option
    When subtotal is applied to each data range
    And one range is selected
    And the "Delete" button on the "Subtotals" dialog is used to delete subtotal on this range
    Then the subtotal result is deleted correctly
    When the "Delete" button on the "Subtotals" dialog is used to delete subtotal on each data range
    Then the subtotal result is deleted one by one
    And the layered button bar on the left side disappears at last

  Scenario: Do subtotals on multiple ranges
    Given more than one range of data is inserted in one sheet for subtotals with the reference data
    When a cell range is selected for subtotal calculation with the first row as column labels
    And "Data - Subtotals" is clicked and subtotal is applied
    Then the subtotal result is displayed in hierarchy according to the specified option
    When another cell range is selected
    And subtotal is applied to it
    Then the subtotal result is displayed in hierarchy according to the specified option
    And the layered bar on the left side is shown correctly
