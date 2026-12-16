# Cluster: 47
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Create and Edit Charts in SC

  Background:
    Given I launch the application and create a spreadsheet document
    And I input data into several columns and rows
    And I select the data
    And I navigate to Insert then Chart and click Finish
    Then a default Normal Column chart is created

  Scenario Outline: Change chart type and apply 3D look
    When I double click the chart to enter edit mode
    And I change the chart type from Column Stacked to Percent Stacked
    And I open the Chart Type dialog
    And I check 3D Look
    And I select Simple style
    And I select <Shape> for the shape option
    And I click OK
    Then the chart shape is updated to <ExpectedResult>

    Examples:
      | Shape    | ExpectedResult  |
      | Box      | Simple Box      |
      | Cylinder | Simple Cylinder |
      | Cone     | Simple Cone     |
      | Pyramid  | Simple Pyramid  |