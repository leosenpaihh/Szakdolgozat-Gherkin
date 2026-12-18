# Csoport: 146
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html

Feature: Data Subtotals functionality in spreadsheet

Background:
  Given I have launched the application
  And I have created a new spreadsheet document
  And I have inserted the following data:
    | Level | Code | No. | Team | Name |
    | BS    | 20   | 4   | B    | Elle |
    | BS    | 20   | 6   | C    | Sweet |
    | BS    | 20   | 2   | A    | Chcomic |
    | CS    | 30   | 5   | A    | Ally |
    | MS    | 10   | 1   | A    | Joker |
    | MS    | 10   | 3   | B    | Kevin |
  And I have selected the cell range
  When I click "Data" then "Subtotals"
  Then the "Subtotal" dialog appears with the "1st Group" tab
  And the "Group by" combo box defaults to the first column label

Scenario Outline: Manage Data Subtotals
  When I select "<GroupColumn>" in the "Group by" box
  And I select "<CalculateColumn>" in the "Calculate subtotals for" box
  And I select "<Function>" in the "Use function" box
  And I click "OK"
  Then the subtotal result is displayed in hierarchy
  And I perform the "<Action>"
  Then the subtotal results should be refreshed or displayed correctly

  Examples:
    | GroupColumn | CalculateColumn | Function | Action |
    | Level       | No.             | Sum      | Modify the source data |
    | Level       | No.             | Sum      | Change the values in source data cells |
    | Level       | No.             | Sum      | Delete rows of source data |

Scenario: Undo and Redo Subtotal operations
  Given I have calculated subtotals for the data
  When I delete rows of source data
  And I perform Undo and Redo operations
  Then the results should be recalculated and work correctly

Scenario: Interaction with Layered buttons for subtotal results
  Given I have calculated subtotals using "Sum"
  When I click the "-" button
  Then the data range should fold
  When I click the "+" button
  Then the data range should unfold
  When I click the "1" button
  Then only the labels of column and the Grand Total are shown
  When I click the "3" button
  Then all data and results are shown
  When I click the "2" button
  Then only the labels of column and the subtotal results are shown

Scenario: Subtotal calculation on non-grouped columns
  When I select "Level" in the "Group by" box
  And I select "No." in the "Calculate subtotals for" box
  And I select "Sum" in the "Use function" box
  And I click "OK"
  Then the subtotal result is displayed correctly
  And the labels format for each group should be "{value} {Function}"
