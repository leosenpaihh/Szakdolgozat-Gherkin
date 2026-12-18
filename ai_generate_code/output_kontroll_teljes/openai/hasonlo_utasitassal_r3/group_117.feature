# Csoport: 117
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html
# Teszt: AOOTest-356_Data-Subtotals_Do_Subtotals_on_multiple_ranges.html

Feature: Data Subtotals

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And multiple ranges of data are inserted into one sheet for Subtotals

  Scenario Outline: Delete subtotals on different subtotal ranges
    Given a cell range is selected for calculating subtotals
    When the "Data -> Subtotals" option is clicked
    Then the subtotal result is displayed in hierarchy according to the specified option
    When another cell range is selected and subtotal is performed
    Then the subtotal result is displayed in hierarchy according to the specified option
    When additional subtotals are performed on remaining data ranges
    Given one range is selected
    When the "Delete" button on the "Subtotals" dialog is used
    Then the subtotal result will be deleted correctly
    When the "Delete" button is used for each remaining subtotals
    Then the subtotal results will be deleted one by one
    And the layered button bar on the left side will disappear at last

  Examples:
    |   |
    |   |

  Scenario Outline: Perform subtotals on multiple ranges
    Given a cell range is selected for calculating subtotals
    When the "Data -> Subtotals" option is clicked
    Then the subtotal result is displayed in hierarchy according to the specified option
    When another cell range is selected
    When subtotals are performed again
    Then the subtotal result is displayed in hierarchy according to the specified option
    When the layered bar on the left side is checked
    Then it is shown correctly

  Examples:
    |   |
    |   |
