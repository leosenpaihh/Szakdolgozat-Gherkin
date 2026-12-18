# Cluster: 87
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 87
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-326_Verify_function_and_Check_menu_Auto_Fill_-_Standard_Filter.html
Feature: Verify function and Check menu Auto Fill - Standard Filter

Background:
Given a new spreadsheet document is created
And the following data is input:
| Column1 | Column2 |
| Number | Value |
| 1 | 10000 |
| 3 | 50000 |
| 1 | 10000 |
| 3 | 45000 |

Scenario: Verify Auto Fill and Menu state with Standard Filter
When I select all cells containing data
And I click "Data" "Filter" "Standard Filter"
Then the "Standard Filter" dialog appears
When I set "Field name" to "Number"
And I set "Condition" to "="
And I set "Value" to "1"
And I click "OK"
Then the selected values are displayed correctly
And the menu "Edit" "Fill" "Sequence" is disabled
When I change the value "1" to "2"
And I use mouse drag to auto fill the second row
Then the cell in the second row changes to "2"
When I instant filter column "Number" to display all data
Then all values are displayed
And the "Number = 3" values remain unchanged
And the menu "Edit" "Fill" "Sequence" is enabled
When I perform undo and redo several times
Then undo and redo work correctly

