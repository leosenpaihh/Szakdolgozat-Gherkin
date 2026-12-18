# Csoport: 7
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Data Subtotals

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for Subtotals:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | OS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | MS    | 30   | 5   | A Ally    |
      | CS    | 10   | 1   | A Joker   |
      | MS    | 10   | 3   | B Kevin   |

  Scenario: Calculate subtotals when no column is selected for subtotals
    Given the cell range for subtotals is selected
    When the user clicks 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the 'Group by' combo box uses the first column label as its default value
    And no check box is checked in 'Calculate subtotals for' in any tab page
    When the user clicks 'OK'
    Then there are no subtotal results
    And the data is sorted according to the values in the column selected in the 'Group by' combo box
    When the user presses Ctrl_Z to undo
    Then the undo works successfully
    When the user repeats opening the 'Subtotal' dialog
    And unchecks 'Pre-sort area according to groups' on the 'Options' tab page
    And clicks 'OK'
    Then there are no subtotal results
    And the data is not sorted

  Scenario: Do not sort data when pre-sort area according to groups is unchecked
    Given the cell range for subtotals is selected
    When the user clicks 'Data -> Subtotals'
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the 'Group by' combo box uses the first column label as its default value
    When the user selects a column label in the 'Group by' combo box
    And selects a check box in 'Calculate subtotals for' for a numeric column
    And selects the function 'Sum' in the 'Use function' box
    And shifts to the 'Options' tab page
    Then the 'Options' tab page appears
    When the user unchecks 'Pre-sort area according to groups'
    Then all items below the label 'Sort' are disabled
    When the user clicks 'OK'
    Then the subtotal result is displayed correctly
    And the data is only grouped and not sorted
