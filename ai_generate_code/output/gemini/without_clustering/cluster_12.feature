# Cluster: 12
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-727_Chart_ContextMenu_DataPoint.html
Feature: Chart Context Menu Data Point Functionality

  Background:
    Given a new document is created
    And input data is provided
    And a chart is created with all elements enabled including title, grid, and data series

  Scenario: Verify context menu operations on a chart data point
    Given a data point on the chart is selected
    When the user right-clicks on the selected data point
    Then a context menu is displayed
    And the user selects Format Data Point
    Then the Data Point dialog is displayed
    When the user modifies settings in the Data Point dialog and clicks ok
    Then the settings are applied to the selected column correctly

    When the user selects Create Single Data Label for the data point
    Then a data label is created for the selected data point

    When the user right-clicks on the data point again
    Then a context menu is displayed
    When the user selects Format Single Data Label
    Then the Format Single Data Label dialog is displayed
    When the user modifies the settings and clicks ok
    Then the settings are applied correctly

    When the user right-clicks on the data point again
    And the user selects Delete Single Data Label
    Then the data label is deleted correctly

    When the user right-clicks on the data point again
    And the user selects Reset Data Point
    Then the data point is reset correctly

# Source: AOOTest-728_Chart_ContextMenu_DataSeries.html
Feature: Chart Context Menu Data Series

  Scenario: Test context menu can work well when select Data Series
    Given a new document is created with input data
    And a chart is created with chart title, grid, and data series
    When I select the data series
    Then the chart area is selected correctly
    When I right click the mouse
    Then a context menu pops up
    When I select Format Data Series
    Then the Data Series dialog pops up
    When I modify settings in the dialog and click ok
    Then settings are applied to the selected data series correctly
    When I select a data series in the Legend area
    And I right click the mouse
    Then a context menu pops up
    When I select Format Data Series
    Then the Data Series dialog pops up
    And settings are applied correctly
    When I select the data series again
    And I right click the mouse
    When I select Create Data Labels
    Then a data label is created for the selected data series
    When I select the previously selected data series
    And I right click the mouse
    Then the context menu pops up showing the Delete Data labels option

