# Csoport: 7
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Data Subtotals functionality

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted into the spreadsheet
      | Level | Code | No | Team | Name |
      | BS    | 20   | 4  | B    | Elle |
      | OS    | 20   | 6  | C    | Sweet |
      | BS    | 20   | 2  | A    | Chcomic |
      | MS    | 30   | 5  | A    | Ally |
      | CS    | 10   | 1  | A    | Joker |
      | MS    | 10   | 3  | B    | Kevin |

  Scenario: Calculate subtotals with no columns selected
    Given the user selects the cell range with data
    When the user clicks Data then Subtotals
    Then the Subtotal dialog appears with the first column label selected in Group by
    And no check boxes are checked in Calculate subtotals for
    And the user clicks OK
    Then there are no subtotal results
    And the data is sorted according to the column selected in Group by
    When the user presses Ctrl Z to undo
    Then the undo operation is successful
    When the user clicks Data then Subtotals
    And the user unchecks Pre-sort area according to groups on the Options tab
    And the user clicks OK
    Then there are no subtotal results
    And the data is not sorted

  Scenario: Calculate subtotals without sorting
    Given the user selects the cell range with data
    When the user clicks Data then Subtotals
    Then the Subtotal dialog appears with the first column label selected in Group by
    When the user selects a column label in Group by
    And the user selects a check box in Calculate subtotals for
    And the user selects the Sum function in Use function
    And the user shifts to the Options tab
    And the user unchecks pre-sort area according to groups
    Then the items under Sort are disabled
    When the user clicks OK
    Then the subtotal result is displayed correctly
    And the data is grouped but not sorted
