# Cluster: 47
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Create charts in SC document

  Background:
    Given the application is launched
    And a SC document is created
    And data is entered in several columns and rows

  Scenario: Create a bar chart in SC document
    When the user selects the data and inserts a chart via the menu
    And clicks the Finish button
    Then a default Normal Column chart is created
    When the user double-clicks the chart to enter edit mode
    Then the chart is in edit mode
    When the user changes the chart type from Column Stacked to Percent Stacked
    Then the chart type is changed

  Scenario Outline: Apply 3D look with simple shape to the chart
    When the user opens the Chart Type dialog
    And checks the 3D Look option
    And selects Simple style
    And selects <shape> for the shape option
    And clicks OK
    Then the chart displays a Simple <shape>

    Examples:
      | shape    |
      | Box      |
      | Cylinder |
      | Cone     |
      | Pyramid  |