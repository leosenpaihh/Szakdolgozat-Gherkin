# Cluster: 144
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Chart Context Menu

  Background:
    Given a new sc document is created with data input and a chart is created
    And chart title, grid, and data series are added with all chart elements enabled

  Scenario: Test context menu works when selecting Y Error Bar
    When one data series is selected and right-clicked
    Then a context menu pops up
    When Create Y Error Bars is selected
    Then Y Error Bars are created successfully
    When the Y Error Bars are selected and right-clicked
    Then a context menu pops up
    When Format Y Error Bars is selected
    Then the Error Bars dialog pops up
    When changes are made and OK is clicked
    Then changes are applied to the mean value line successfully
    When the Y Error Bars are selected and right-clicked again
    Then a context menu pops up
    When Data Range is selected
    Then the data range dialog pops up
    When changes are made
    Then changes are applied to the chart successfully

  Scenario: Test context menu works when selecting Mean Value Line
    When one data series is selected and right-clicked
    Then a context menu pops up
    When Create Mean Value Line is selected
    Then the Mean Value Line is created successfully
    When the mean value line is selected and right-clicked
    Then a context menu pops up
    When Format Mean Value Line is selected
    Then the Mean Value Line dialog pops up
    When changes are made and OK is clicked
    Then changes are applied to the mean value line successfully
    When the mean value line is selected and right-clicked again
    Then a context menu pops up
    When Data Range is selected
    Then the data range dialog pops up
    When changes are made
    Then changes are applied to the chart successfully

  Scenario: Test context menu works when selecting Data Label
    When one data series is selected and right-clicked
    Then a context menu pops up
    When Create data label is selected
    Then the data label is created successfully
    When one data label is selected and right-clicked
    Then a context menu pops up
    When Format Data Labels is selected
    Then the Data Labels dialog pops up
    When changes are made and OK is clicked
    Then Data Labels for the selected data series are changed successfully
    When one data label is selected and right-clicked again
    And Chart Type is selected
    Then the Chart Type dialog pops up
    When the chart type is changed and OK is clicked
    Then the chart type is changed correctly