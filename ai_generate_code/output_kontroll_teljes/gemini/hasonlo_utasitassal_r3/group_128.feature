# Csoport: 128
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document is open
And data has been input and a chart has been created
And all chart elements are enabled including title, grid, and data series

Scenario Outline: Manage chart elements via context menu
Given I have selected a <chart_element>
When I right click the mouse
Then the context menu should display
And I select "<action>"
Then the "<expected_result>" should occur

Examples:
| chart_element | action | expected_result |
| data series | Create Trend Line | Trend Line created |
| trend line | Format Trend Line | Format Trend Line dialog |
| trend line | Create Trend Line Equation | Equation created |
| trend line | Delete Trend Line Equation | Equation deleted |
| trend line | Create R2 and Trend Line Equation | R2 and Equation created |
| trend line | Delete R2 | R2 deleted |
| trend line | Position and Size | Position and Size dialog |
| data series | Create Mean Value Line | Mean Value Line added |
| data series | Format Mean Value Line | Format Mean Value Line dialog |
| data series | Create Y Error Bars | Y Error Bars dialog |
| data series | Format Y Error Bars | Error Bars dialog |
| data series | Delete Trend Line | Trend Line deleted |
| data series | Delete Trend Line Equation | Trend Line Equation deleted |
| data series | Delete Mean Value Line | Mean Value Line deleted |
| data series | Delete Y Error Bars | Y Error Bars deleted |
