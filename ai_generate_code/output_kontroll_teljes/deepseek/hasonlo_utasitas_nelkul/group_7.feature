# Csoport: 7
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Data Subtotals

  Scenario: Calculate subtotals for no column selected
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
    When the cell range that you want to calculate subtotals for is selected
    And 'Data -> Subtotals' is clicked
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When it is ensured that there is no check box checked in box 'Calculate subtotals for' in any tab page
    And the 'OK' button is clicked
    Then there is no subtotal results
    But the data are sorted according to the values in the column of which label is selected in combo box Group by
    When Ctrl_Z is pressed to Undo it
    Then it works successfully
    When the previous steps are repeated
    And the 'Pre-sort area according to groups' is unchecked on 'Options' tab page
    And the 'OK' button is clicked
    Then there is no subtotal results
    And the data are not sorted

  Scenario: Options Sort - Do not sort
    Given the application is launched
    And a new spreadsheet document is created
    And the following data is inserted for Subtotals:
      | Level | Code | No. | Team Name |
      | BS    | 20   | 4   | B Elle    |
      | BS    | 20   | 6   | C Sweet   |
      | BS    | 20   | 2   | A Chcomic |
      | CS    | 30   | 5   | A Ally    |
      | MS    | 10   | 1   | A Joker   |
      | CS    | 10   | 3   | B Kevin   |
    When the cell range that you want to calculate subtotals for is selected
    And 'Data -> Subtotals' is clicked
    Then the 'Subtotal' dialog appears
    And the current tab page is '1st Group'
    And the combo box 'Group by' uses the first column label as its default value
    When a column label which will be used to group the data is selected in the 'Group by' combo box
    And a check box of the column labels which contains numbers that you want to subtotal is selected in the 'Calculate subtotals for' box
    And the function 'Sum' is selected in the 'Use function' box
    And the tab page 'Options' is selected
    Then the tab page 'Options' appears
    When the check box 'pre-sort area according to groups' is unchecked
    Then all items below label 'Sort' are disabled
    When the 'OK' button is clicked
    Then the subtotal result is displayed correctly
    And the data only be grouped, do not be sorted
