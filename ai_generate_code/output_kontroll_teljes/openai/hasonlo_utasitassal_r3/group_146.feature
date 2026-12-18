# Csoport: 146
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html

Feature: Data Subtotals Functionality

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And some data for subtotals is inserted with the following reference:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |

  Scenario Outline: Refreshing and recalculating subtotal results
    Given I select the cell range to calculate subtotals
    When I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    When I select a column label in the 'Group by' combo box
    And I select checkboxes for the columns containing numbers in 'Calculate subtotals for'
    And I select a function in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    Examples:
      | step                          | expected result                             |
      | "modify the source data"     | "the results will be refreshed automatically. They are correct." |
      | "change the values in source data cells" | "the subtotal results will be recalculated and refreshed." |
      | "delete rows of source data" | "the results will be recalculated and refreshed automatically. They are correct." |
      | "undo and redo"              | "it works correctly."                      |

  Scenario: Layered buttons on the left sidebar for subtotal results
    Given I select the cell range to calculate subtotals
    When I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    When I select the function 'Sum' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy according to the 1st group option specified
    When I click the '-' button to fold the data range
    Then it works successfully
    When I click the '+' button to unfold the data range
    Then it works successfully
    When I click the '1' button on the top of the left sidebar
    Then all layers will be folded, only the labels of column and the Grand Total are shown
    When I click the '3' button on the top of the left sidebar
    Then all layers will be unfolded, all data and results are shown
    When I click the '2' button on the top of the left sidebar
    Then all data layers will be unfolded, only the labels of column and the subtotal results are shown

  Scenario: Label subtotal on one column not used for group by
    Given I select the cell range to calculate subtotals
    When I click 'Data - Subtotals'
    Then the 'Subtotal' dialog appears
    And the combo box 'Group by' uses the first column label as its default value
    When I select one checkbox for the column containing numbers in 'Calculate subtotals for' not the column 'Group by'
    And I select the function 'Sum' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed correctly
    When I check the labels for subtotal results
    Then the labels' format for each group is {value} {Function}
