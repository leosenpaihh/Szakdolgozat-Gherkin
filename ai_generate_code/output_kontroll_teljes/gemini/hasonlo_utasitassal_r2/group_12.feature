# Csoport: 12
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Operations

  Background:
    Given a new spreadsheet document is created
    And data is entered and a chart is created with all chart elements enabled

  Scenario: Test context menu functionality for chart data points
    When I select a chart data point
    And I right click the data point
    Then a context menu should be displayed
    When I select Format Data Point
    Then the Data Point dialog should be displayed
    When I apply settings in the Data Point dialog and click ok
    Then the settings should be applied to the selected column
    When I select the data point and right click
    And I select Create Single Data Label
    Then a data label should be created for the selected data point
    When I select the data point again and right click
    And I select Format Single Data Label
    Then the Format Single Data Label dialog should be displayed
    When I apply changes and click ok
    Then the settings should be applied correctly
    When I select the data point and right click
    And I select Delete Single Data Label
    Then the data label should be deleted correctly
    When I select the data point and right click
    And I select Reset Data Point
    Then the data point should be reset correctly

  Scenario: Test context menu functionality for chart data series
    When I select a data series
    And I right click the data series
    Then a context menu should be displayed
    When I select Format Data Series
    Then the Data Series dialog should be displayed
    When I apply settings in the dialog and click ok
    Then the settings should be applied to the selected data series
    When I select a data series in the legend area
    And I right click
    Then a context menu should be displayed
    When I select Format Data Series
    Then the Data Series dialog should be displayed
    When I apply settings in the dialog and click ok
    Then the settings should be applied correctly
    When I select a data series and right click
    And I select Create Data Labels
    Then a data label should be created for the selected data series
    When I select the data series again and right click
    Then the context menu should display the Delete Data Labels option
