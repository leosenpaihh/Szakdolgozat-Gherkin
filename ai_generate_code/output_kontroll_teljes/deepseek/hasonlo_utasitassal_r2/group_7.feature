# Csoport: 7
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Data Subtotals

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for Subtotals
      | Level Code | No. | Team Name |
      | BS         | 20  | 4 B Elle  |
      | OS         | 20  | 6 C Sweet |
      | BS         | 20  | 2 A Chcomic |
      | MS         | 30  | 5 A Ally  |
      | CS         | 10  | 1 A Joker |
      | MS         | 10  | 3 B Kevin |

  Scenario: Calculate subtotals when no column is selected for subtotals
    Given the cell range for subtotals is selected
    When "Data -> Subtotals" is clicked
    Then the "Subtotal" dialog appears with the "1st Group" tab page active
    And the "Group by" combo box uses the first column label as its default value
    And no check box is checked in the "Calculate subtotals for" box in any tab page
    When the "OK" button is clicked
    Then no subtotal results are displayed
    And the data is sorted according to the values in the column selected in the "Group by" combo box
    When Ctrl+Z is pressed to undo
    Then the undo works successfully
    When "Data -> Subtotals" is clicked again
    And the "Pre-sort area according to groups" option is unchecked on the "Options" tab page
    And the "OK" button is clicked
    Then no subtotal results are displayed
    And the data is not sorted

  Scenario: Do not sort data when pre-sort option is unchecked
    Given the cell range for subtotals is selected
    When "Data -> Subtotals" is clicked
    Then the "Subtotal" dialog appears with the "1st Group" tab page active
    And the "Group by" combo box uses the first column label as its default value
    When a column label is selected in the "Group by" combo box to group the data
    And a check box of a numeric column label is selected in the "Calculate subtotals for" box
    And the "Sum" function is selected in the "Use function" box
    And the "Options" tab page is selected
    Then the "Options" tab page appears
    When the "Pre-sort area according to groups" check box is unchecked
    Then all items below the "Sort" label are disabled
    When the "OK" button is clicked
    Then the subtotal result is displayed correctly
    And the data is only grouped and not sorted
