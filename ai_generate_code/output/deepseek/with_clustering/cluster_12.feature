# Cluster: 12
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Chart Context Menu

  Background:
    Given a new spreadsheet document is created
    And some data is entered and a chart is created
    And chart title, grid, and data series are added with all chart elements enabled

  Scenario Outline: Context menu on chart data point
    Given the chart data point is selected
    When the user right-clicks the mouse
    Then the context menu pops up
    And the 3D view option is only displayed for 3D chart types
    When the user selects "<option>"
    Then "<expected_result>"
    When the user makes settings in the dialog and clicks OK
    Then the settings are applied correctly

    Examples:
      | option                        | expected_result                              |
      | Format Data Point             | the Data Point dialog pops up                |
      | Create Single Data Label      | a data label is created for the selected data point |
      | Format Single Data Label      | the single data label dialog pops up         |
      | Delete Single Data Label      | the data label is deleted correctly          |
      | Reset Data Point              | the data point is reset correctly            |

  Scenario Outline: Context menu on data series
    Given the data series is selected
    When the user right-clicks the mouse
    Then the context menu pops up
    And the 3D view option is only displayed for 3D chart types
    When the user selects "<option>"
    Then "<expected_result>"
    When the user makes settings in the dialog and clicks OK
    Then the settings are applied correctly

    Examples:
      | option                        | expected_result                              |
      | Format Data Series            | the Data Series dialog pops up               |
      | Create Data Labels            | data labels are created for the selected data series |

  Scenario: Context menu on data series in legend area
    Given a data series in the legend area is selected
    When the user right-clicks the mouse
    Then the context menu pops up
    When the user selects Format Data Series
    Then the Data Series dialog pops up
    And the settings are applied correctly after making changes

  Scenario: Delete data labels option appears for selected data series
    Given data labels are created for the selected data series
    When the user right-clicks the same data series again
    Then the context menu displays the Delete Data Labels option