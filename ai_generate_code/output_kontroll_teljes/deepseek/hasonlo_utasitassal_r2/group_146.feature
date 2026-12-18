# Csoport: 146
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html

Feature: Data Subtotals

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And the following data for subtotals is inserted:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario: Subtotal results can be refreshed automatically
    Given the cell range for subtotals is selected
    When the Subtotals dialog is opened
    And a column label is selected in the Group by combo box
    And a numeric column label is checked in the Calculate subtotals for box
    And a function is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the source data is modified
    Then the subtotal results are refreshed automatically and are correct

  Scenario: Subtotals are recalculated when source data changes
    Given the cell range for subtotals is selected
    When the Subtotals dialog is opened
    And a column label is selected in the Group by combo box
    And a numeric column label is checked in the Calculate subtotals for box
    And a function is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When values in some source data cells are changed
    Then the subtotal results are recalculated and refreshed

  Scenario: Subtotals are recalculated and refreshed when data rows are deleted
    Given the cell range for subtotals is selected
    When the Subtotals dialog is opened
    And a column label is selected in the Group by combo box
    And a numeric column label is checked in the Calculate subtotals for box
    And a function is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When rows of source data are deleted
    Then the subtotal results are recalculated and refreshed automatically and are correct
    When the action is undone and redone
    Then it works correctly

  Scenario: Layered buttons on left side bar control subtotal result display
    Given the cell range for subtotals is selected
    When the Subtotals dialog is opened
    And a column label is selected in the Group by combo box
    And a numeric column label is checked in the Calculate subtotals for box
    And the function Sum is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed in hierarchy according to the 1st group option
    When the minus button is clicked to fold the data range
    Then the data range is folded successfully
    When the plus button is clicked to unfold the data range
    Then the data range is unfolded successfully
    When the 1 button on the top of the left side bar is clicked
    Then all layers are folded and only column labels and the Grand Total are shown
    When the 3 button on the top of the left side bar is clicked
    Then all layers are unfolded and all data and results are shown
    When the 2 button on the top of the left side bar is clicked
    Then all data layers are unfolded and only column labels and subtotal results are shown

  Scenario: Subtotal is applied on one column not used for Group by
    Given the cell range for subtotals is selected
    When the Subtotals dialog is opened
    And a column label is selected in the Group by combo box
    And one numeric column label not used for Group by is checked in the Calculate subtotals for box
    And the function Sum is selected in the Use function box
    And OK is clicked
    Then the subtotal result is displayed correctly
    And the labels format for each group is "{value} {Function}"
