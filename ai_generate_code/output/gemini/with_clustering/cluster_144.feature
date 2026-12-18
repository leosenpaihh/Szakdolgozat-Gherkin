# Cluster: 144
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Chart context menu functionality

  Background:
    Given a new spreadsheet document is open
    And data is input and a chart is created
    And all chart elements including title, grid, and data series are enabled

  Scenario Outline: Verify chart context menu operations for specific elements
    Given a data series is selected
    When I right click the data series
    And I select <create_option> from the context menu
    Then the <element_name> is created successfully
    When I right click the <element_name>
    Then a context menu pops up
    When I select <format_option> from the context menu
    Then the <dialog_name> dialog pops up
    And I make changes and click ok
    Then changes are applied to the <element_name> successfully
    When I right click the <element_name>
    And I select Data Range from the context menu
    Then the data range dialog pops up
    And I make changes to the data range
    Then changes are applied to the chart successfully

    Examples:
      | create_option             | element_name     | format_option             | dialog_name            |
      | Create Y Error Bars       | Y Error Bars     | Format Y Error Bars       | Error Bars dialog      |
      | Create Mean Value Line    | Mean Value Line  | Format Mean Value Line    | Mean value Line dialog |

  Scenario: Verify chart context menu operations for Data Labels
    Given a data series is selected
    When I right click the data series
    And I select Create data label from the context menu
    Then the data label is created successfully
    When I right click the data label
    Then a context menu pops up
    When I select Format Data Labels from the context menu
    Then the Data Labels dialog pops up
    And I make changes and click ok
    Then Data Labels for selected data series are changed successfully
    When I right click the data label
    And I select Chart Type from the context menu
    Then the Chart Type dialog pops up
    And I change chart type and click OK
    Then the chart type is changed correctly