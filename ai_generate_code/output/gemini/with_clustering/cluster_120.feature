# Cluster: 120
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 120
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-797_SW_Chart_Hierarchical_axis.html
Feature: Hierarchical axis functionality in SW charts

Scenario: Test Hierarchical axis works well for sw
Given a new sw document
And a chart is created in this document
When I double click the new created chart to enter into edit mode
And I right click mouse and select Chart data table from context menu
Then a dialog pops up with an icon Insert Category
When I mouse hover on this icon
Then the tooltip shows 'Insert Text Column'
When I click the icon insert Text Column
Then a new category is inserted
When I insert some data in the new category
And I click Ok
Then the X Axis is updated correctly
When I enter edit mode again and select chart data from context menu
And I delete the new inserted category and click Ok
Then the category is deleted correctly and chart is updated
When I press ctrl+Z
Then the action is undone correctly
When I save this file to odt format and reopen
Then the file reopens correctly
When I save this file to doc format and reopen both in AOO and MS office
Then the file reopens correctly

