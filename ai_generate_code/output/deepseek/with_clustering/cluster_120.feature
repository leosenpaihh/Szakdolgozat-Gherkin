# Cluster: 120
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 120
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-797_SW_Chart_Hierarchical_axis.html
Feature: Hierarchical axis works well for sw

Scenario: Test hierarchical axis functionality in a spreadsheet chart
Given a new spreadsheet document is created
When a chart is created in this document
And the user double clicks the new created chart to enter edit mode
And the user right clicks the mouse and selects Chart data table from the context menu
Then a dialog pops up and there is an Insert Category icon
When the mouse hovers on this icon
Then the tooltip shows Insert Text Column
When the user clicks the icon to insert a Text Column
Then a new category is inserted
When the user inserts some data in the new inserted category
Then the input is correct
When the user clicks Ok
Then the X Axis is displayed correctly
When the user enters edit mode again and selects chart data from the context menu
And the user deletes the new inserted category and clicks Ok
Then the category is deleted correctly and the chart is updated
When the user presses ctrl+Z
Then the undo is performed correctly
When the user saves this file to odt format and reopens it
Then it reopens correctly
When the user saves this file to doc format and reopens both in AOO and MS office
Then it reopens correctly

