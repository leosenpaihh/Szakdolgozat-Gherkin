# Csoport: 144
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html

Feature: Chart Context Menu Operations

Background:
Given a new spreadsheet document is created
And data is input and a chart is created
And all chart elements including title, grid, and data series are added
And one data series is selected

Scenario Outline: Test context menu functionality for chart elements
When I right click the data series
And I select <creation_option>
And I right click the <element_type>
And I select <format_option>
And I make changes in the dialog and click ok
Then the changes are applied to the <element_type> successfully
When I right click the <element_type>
And I select Data Range
Then the data range dialog pops up
When I make changes and click ok
Then the changes are applied to the chart successfully

Examples:
| creation_option           | element_type          | format_option             |
| Create Y Error Bars       | Y Error Bars          | Format Y Error Bars       |
| Create Mean Value Line    | mean value line       | Format Mean Value Line    |

Scenario: Test context menu functionality for data labels
When I right click the data series
And I select Create data label
Then data labels are created successfully
When I right click a data label
And I select Format Data Labels
Then the Data Labels dialog pops up
When I make changes and click ok
Then the Data Labels for the selected data series are changed successfully
When I right click a data label
And I select Chart Type
Then the Chart Type dialog pops up
When I change the chart type and click OK
Then the chart type is changed correctly
