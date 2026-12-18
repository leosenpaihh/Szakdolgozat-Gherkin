# Csoport: 128
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document is created
And data is input to create a chart
And all chart elements including title, grid, and data series are enabled

Scenario Outline: Manage chart elements via context menu
When I select the <element>
And I right-click the mouse
And I select <action> from the context menu
And I apply changes in the dialog
Then the <expected_result> is applied successfully

Examples:
| element      | action                       | expected_result                 |
| data series  | Create Trend Line            | Trend line created              |
| trend line   | Format Trend Line            | Trend line changes applied      |
| trend line   | Create Trend Line Equation   | Equation created                |
| equation box | Format Trend Line Equation   | Equation settings applied       |
| equation box | Delete Trend Line Equation   | Equation deleted                |
| data series  | Create Mean Value Line       | Mean Value line added           |
| mean line    | Format Mean Value Line       | Mean Value line changes applied |
| data series  | Create Y Error Bars          | Error bars settings applied     |
| error bars   | Format Y Error Bars          | Error bars changes applied      |
| equation box | Delete R2                    | R2 deleted                      |
| equation box | Position and Size            | Position and Size applied       |

Scenario: Verify cleanup of chart elements
Given a data series is selected
When I right-click the mouse
And I select "Delete Trend Line" from the context menu
And I select "Delete Trend Line Equation" from the context menu
And I select "Delete Mean Value Line" from the context menu
And I select "Delete Y Error Bars" from the context menu
Then all selected elements are deleted successfully
