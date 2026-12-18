# Csoport: 128
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Chart Context Menu

  Scenario: Test context menu can work well when select Legend
    Given a new sc document with some data and a chart
    And chart title, grid, and data series are added with all chart elements enabled
    When one data series is selected and right-clicked
    Then the context menu is displayed
    When Create Trend Line is selected
    Then the trend line is created successfully
    When the trend line is selected and right-clicked
    Then the context menu is displayed
    When Format Trend Line is selected
    Then the Trend Line dialog is displayed
    When some changes are made and OK is clicked
    Then the changes are applied to the trend line successfully
    When the trend line is right-clicked and Create Trend Line Equation is selected
    Then the equation is created correctly
    When the trend line is right-clicked again
    Then the context menu shows the expected options
    When Format Trend Line Equation is selected
    Then the Format Trend Line Equation dialog is displayed
    When some changes are made and OK is clicked
    Then the settings are applied correctly
    When the trend line is right-clicked and Delete Trend Line Equation is selected
    Then the trend line equation is deleted correctly
    When the trend line is right-clicked and Create R2 and Trend Line Equation is selected
    Then the trend line with R2 and equation is created
    When the equation text box is selected and right-clicked
    Then the context menu is displayed
    When Delete R2 is selected
    Then the R2 is deleted correctly
    When the equation text box is right-clicked again
    And Position and Size is selected
    Then the Position and Size dialog is displayed
    When some changes are made and OK is clicked
    Then the changes are applied correctly

  Scenario: Test context menu can work well when select Data Series
    Given a new sc document with some data and a chart
    And chart title, grid, and data series are added with all chart elements enabled
    When a data series is selected
    Then the chart area is selected correctly
    When the data series is right-clicked
    Then the context menu is displayed
    When Create Trend Line is selected
    Then the Trend Line dialog is displayed
    When some changes are made and OK is clicked
    Then the trend line is created for this data series
    When the data series is selected again and right-clicked
    Then the context menu includes Format Trend Line and Delete Trend Line
    When Create Trend Line Equation is selected
    Then an equation is created
    When the data series is right-clicked again
    Then the context menu is displayed with expected options
    When Create Mean Value Line is selected
    Then the mean value line is added
    When the data series is right-clicked again
    Then the context menu is displayed with expected options
    When Format Mean Value Line is selected
    Then the Format Mean Value Line dialog is displayed
    When some changes are made and OK is clicked
    Then the settings are applied
    When the data series is right-clicked again and Create Y Error Bars is selected
    Then the Y Error Bars dialog is displayed
    When some changes are made and OK is clicked
    Then the settings are applied correctly
    When the data series is right-clicked again
    Then the context menu displays Delete Trend Line
    When Format Y Error Bars is selected
    Then the Error Bars dialog is displayed
    When some changes are made and OK is clicked
    Then the changes are applied correctly
    When the data series is right-clicked and Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, and Delete Y Error Bars are selected respectively
    Then each item is deleted successfully
