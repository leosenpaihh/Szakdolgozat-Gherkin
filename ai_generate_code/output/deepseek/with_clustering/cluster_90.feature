# Cluster: 90
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Chart Refresh

  Scenario Outline: Refresh chart after modifying data source and range in a spreadsheet document
    Given the application is launched and a spreadsheet document is created
    When data is entered in several columns and rows
    And sample data is selected and a chart is created
    And the data source is modified
    Then the chart is refreshed correctly
    When the data range is modified
    Then the chart is refreshed correctly
    When the chart is double-clicked to enter edit mode
    And the chart type is selected from the context menu
    And the chart type is changed to a "<chartType>" within the same category
    Then the chart changes correctly
    And undo restores the previous chart correctly
    And redo reapplies the chart change correctly

    Examples:
      | chartType |
      | different chart of same type |
      | different chart category |

  Scenario Outline: Refresh chart after modifying chart data in a text document
    Given a text document is created
    When a chart is inserted from the main menu via Insert - Object - Chart
    And a "<chartType>" chart type is selected and confirmed
    Then the chart is created correctly
    When the chart is double-clicked and the chart data dialog is opened from the context menu
    Then the chart data dialog appears
    When the chart data is modified and confirmed
    Then the chart is refreshed correctly
    And undo restores the previous chart data correctly
    And redo reapplies the chart data change correctly
    When the chart is double-clicked to enter edit mode
    And the chart type is selected from the context menu
    And the chart type is changed to a "<chartType>" within the same category
    Then the chart changes correctly
    And undo restores the previous chart correctly
    And redo reapplies the chart change correctly

    Examples:
      | chartType |
      | different chart of same type |
      | different chart category |