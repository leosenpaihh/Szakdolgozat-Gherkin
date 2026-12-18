# Csoport: 12
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Functionality

  Background:
    Given a new sc document with data and a chart is created
    And chart title, grid, data series and all chart elements are enabled

  Scenario: Context menu operations on chart data point
    When the chart data point is selected
    And the mouse is right-clicked
    Then the context menu is displayed
    When Format Data Point is selected
    Then the Data Point dialog is displayed
    When settings are made in the Data Point dialog and confirmed
    Then the settings are applied to the selected data point
    When the data point is right-clicked again
    And Create Single Data Label is selected
    Then the Data Label is created for the selected data point
    When the selected data point is right-clicked again
    Then the context menu includes Format Single Data Label
    When Format Single Data Label is selected
    Then the Format Single Data Label dialog is displayed
    When changes are made and confirmed
    Then the settings are applied correctly
    When the selected data point is right-clicked again
    And Delete Single Data Label is selected
    Then the Data Label is deleted correctly
    When the selected data point is right-clicked again
    And Reset Data Point is selected
    Then the data point is reset correctly

  Scenario: Context menu operations on chart data series
    When the data series is selected
    And the mouse is right-clicked
    Then the context menu is displayed
    When Format Data Series is selected
    Then the Data Series dialog is displayed
    When settings are made in the Data Series dialog and confirmed
    Then the settings are applied to the selected data series
    When a data series in the Legend area is selected
    And the mouse is right-clicked
    Then the context menu is displayed
    When Format Data Series is selected
    Then the Data Series dialog is displayed
    When settings are made in the Data Series dialog and confirmed
    Then the settings are applied correctly
    When the data series is right-clicked again
    And Create Data Labels is selected
    Then the Data Label is created for the selected data series
    When the selected data series is right-clicked again
    Then the context menu includes Delete Data Labels
