# Cluster: 128
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Chart Context Menu Functionality

  Background:
    Given a new spreadsheet document is created
    And data is entered and a chart is generated
    And all chart elements including title, grid, and data series are enabled

  Scenario Outline: Manage chart elements via context menu
    When I select the <element> and right click
    And I choose <action> from the context menu
    Then the <expected_result> should be performed successfully

    Examples:
      | element       | action                       | expected_result                  |
      | data series   | Create Trend Line            | Trend Line created               |
      | trend line    | Format Trend Line            | Format Trend Line dialog opens   |
      | trend line    | Create Trend Line Equation   | Trend Line Equation created      |
      | trend line    | Format Trend Line Equation   | Format Trend Line Equation opens |
      | trend line    | Delete Trend Line Equation   | Trend Line Equation deleted      |
      | data series   | Create Mean Value Line       | Mean Value line added            |
      | mean value    | Format Mean Value Line       | Mean Value Line dialog opens     |
      | data series   | Create Y Error Bars          | Y Error Bars dialog opens        |
      | error bars    | Format Y Error Bars          | Error Bars dialog opens          |
      | equation box  | Position and Size            | Position and Size dialog opens   |
      | equation box  | Delete R2                    | R2 deleted                       |

  Scenario: Delete chart trend components
    Given a chart with trend components exists
    When I select the data series and right click
    And I select "Delete Trend Line" from the context menu
    And I select "Delete Trend Line Equation" from the context menu
    And I select "Delete Mean Value Line" from the context menu
    And I select "Delete Y Error Bars" from the context menu
    Then all selected components should be deleted successfully