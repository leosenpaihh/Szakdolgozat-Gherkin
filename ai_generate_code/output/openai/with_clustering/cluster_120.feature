# Cluster: 120
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 120
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-797_SW_Chart_Hierarchical_axis.html
Feature: Test Hierarchical axis works well for sw

  Background: 
    Given a new sw document

  Scenario: Validate chart hierarchical axis functionality
    When I create a chart in this document
    And I double click the new created chart to enter edit mode
    And I right click the mouse and select Chart data table from the context menu
    Then a dialog pops up and I check that there is an icon Insert Category
    When I mouse hover on this icon
    Then a tooltip shows 'Insert Text Column'
    When I click the icon to insert Text Column
    Then a new category is inserted
    When I insert some data in the new inserted category
    And I click Ok
    Then the X Axis is like below
    When I enter edit mode again and select chart data from the context menu
    And I delete the new inserted category and click Ok
    Then the category is deleted correctly and the chart is updated
    When I press ctrl+Z
    Then it undoes correctly
    When I save this file to odt format and reopen
    Then it reopens correctly
    When I save this file to doc format and reopen both in AOO and MS Office
    Then it reopens correctly

