# Csoport: 146
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-373_Data-Subtotals_Result_can_be_refreshed_automatically.html
# Teszt: AOOTest-371_Data-Subtotals_Recalculates_subtotals_when_source_data_changed.html
# Teszt: AOOTest-377_AOO4.0Data-Subtotals_Recalculate_and_refresh_results_when_data_rows_deleted.html
# Teszt: AOOTest-366_Data-Subtotals_Layered_buttons_on_left_side_bar_for_subtotal_results.html
# Teszt: AOOTest-365_Data-Subtotals_Label-Subtotal_on_one_column_not_the_used_for_Group_by.html

Feature: Data Subtotals Functionality

Background:
  Given I launch the spreadsheet application
  And I create a new spreadsheet document
  And I insert the following data for subtotals:
    | Level | Code | No | Team Name |
    | BS    | 20   | 4  | B Elle    |
    | BS    | 20   | 6  | C Sweet   |
    | BS    | 20   | 2  | A Chcomic |
    | CS    | 30   | 5  | A Ally    |
    | MS    | 10   | 1  | A Joker   |
    | MS    | 10   | 3  | B Kevin   |

Scenario: Verify subtotal result refreshes automatically
  When I select the data range
  And I click "Data" then "Subtotals"
  Then the "Subtotal" dialog appears with the "1st Group" tab active
  And "Group by" defaults to the first column label
  When I select a column label in "Group by"
  And I select a column label in "Calculate subtotals for"
  And I select a function in "Use function"
  And I click "OK"
  Then the subtotal result is displayed in hierarchy
  When I modify the source data
  Then the subtotal results are refreshed automatically and are correct

Scenario: Verify subtotal recalculates when source data is changed
  When I select the data range
  And I click "Data" then "Subtotals"
  And I select a column label in "Group by"
  And I select a column label in "Calculate subtotals for"
  And I select a function in "Use function"
  And I click "OK"
  Then the subtotal result is displayed in hierarchy
  When I change the values in source data cells
  Then the subtotal results are recalculated and refreshed

Scenario: Verify subtotal recalculates and refreshes when data rows are deleted
  When I select the data range
  And I click "Data" then "Subtotals"
  And I select a column label in "Group by"
  And I select a column label in "Calculate subtotals for"
  And I select a function in "Use function"
  And I click "OK"
  Then the subtotal result is displayed in hierarchy
  When I delete rows of source data
  Then the results are recalculated and refreshed automatically
  When I perform undo and redo
  Then it works correctly

Scenario: Verify layered buttons functionality for subtotal results
  When I select the data range
  And I click "Data" then "Subtotals"
  And I select a column label in "Group by"
  And I select a column label in "Calculate subtotals for"
  And I select the function "Sum"
  And I click "OK"
  Then the subtotal result is displayed in hierarchy
  When I click the "-" button
  Then the data range is folded
  When I click the "+" button
  Then the data range is unfolded
  When I click the "1" button
  Then all layers are folded showing only column labels and Grand Total
  When I click the "3" button
  Then all layers are unfolded showing all data and results
  When I click the "2" button
  Then all data layers are unfolded showing only column labels and subtotal results

Scenario: Verify label format when subtotalling on a column other than the group by column
  Given I insert specific data for column mismatch test
  When I select the data range
  And I click "Data" then "Subtotals"
  And I select a column label in "Group by"
  And I select a checkbox in "Calculate subtotals for" that is not the "Group by" column
  And I select the function "Sum"
  And I click "OK"
  Then the subtotal result is displayed correctly
  And the labels for subtotal results follow the format "{value} {Function}"
