# Csoport: 128
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Chart Context Menu Operations

  Background:
    Given a new sc document is created with data and a chart

  Scenario: Test context menu functions when selecting Legend
    Given all chart elements are enabled including chart title, grid, and data series
    When one data series is selected and right-clicked
    Then the context menu is displayed
    When Create Trend Line is selected
    Then the trend line is created successfully
    When the trend line is selected and right-clicked
    Then the context menu is displayed
    When Format Trend Line is selected
    Then the Trend Line dialog appears
    When changes are made and OK is clicked
    Then changes are applied to the trend line successfully
    When the trend line is right-clicked and Create Trend Line Equation is selected
    Then the equation is created correctly
    When the trend line is right-clicked again
    Then the context menu displays updated options
    When Format Trend Line Equation is selected
    Then the Trend Line Equation dialog appears
    When changes are made and OK is clicked
    Then settings are applied correctly
    When the trend line is right-clicked and Delete Trend Line Equation is selected
    Then the equation is deleted correctly
    When the trend line is right-clicked and Create R2 and Trend Line Equation is selected
    Then the trend line with R2 and equation is created
    When the equation text box is selected and right-clicked
    Then the context menu is displayed
    When Delete R2 is selected
    Then R2 is deleted correctly
    When the equation text box is right-clicked again and Position and Size is selected
    Then the Position and Size dialog appears
    When changes are made and OK is clicked
    Then changes are applied correctly

  Scenario: Test context menu functions when selecting Data Series
    Given all chart elements are enabled including chart title, grid, and data series
    When a data series is selected
    Then the chart area is selected correctly
    When the data series is right-clicked
    Then the context menu is displayed
    When Create Trend Line is selected
    Then the Trend Line dialog appears
    When changes are made and OK is clicked
    Then the trend line is created for the data series
    When the data series is selected again and right-clicked
    Then the context menu displays Format Trend Line and Delete Trend Line options
    When Create Trend Line Equation is selected
    Then the equation is created
    When the data series is right-clicked again and Create Mean Value Line is selected
    Then the Mean Value Line is added
    When the data series is right-clicked again and Format Mean Value Line is selected
    Then the Mean Value Line dialog appears
    When changes are made and OK is clicked
    Then settings are applied
    When the data series is right-clicked again and Create Y Error Bars is selected
    Then the Y Error Bars dialog appears
    When changes are made and OK is clicked
    Then settings are applied correctly
    When the data series is right-clicked again and Format Y Error Bars is selected
    Then the Error Bars dialog appears
    When changes are made and OK is clicked
    Then changes are applied correctly
    When the data series is right-clicked and Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, and Delete Y Error Bars are selected respectively
    Then all selected items are deleted successfully
