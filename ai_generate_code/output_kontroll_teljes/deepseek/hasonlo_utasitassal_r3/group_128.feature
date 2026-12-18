# Csoport: 128
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Chart Context Menu Functionality

  Scenario: Test context menu can work well when select Legend
    Given a new sc document with data and a chart
    And chart title, grid, and data series are added
    When one data series is selected and right-clicked
    Then a context menu is displayed
    When "Create Trend Line" is selected
    Then a trend line is created successfully
    When the trend line is selected and right-clicked
    Then a context menu is displayed
    When "Format Trend Line" is selected
    Then the Trend Line dialog is displayed
    When changes are made and OK is clicked
    Then the changes are applied to the trend line successfully
    When the trend line is right-clicked and "Create Trend Line Equation" is selected
    Then the equation is created correctly
    When the trend line is right-clicked again
    Then the context menu is updated accordingly
    When "Format Trend Line Equation" is selected
    Then the Trend Line Equation dialog is displayed
    When changes are made and OK is clicked
    Then the settings are applied correctly
    When the trend line is right-clicked and "Delete Trend Line Equation" is selected
    Then the equation is deleted correctly
    When the trend line is right-clicked and "Create R2 and Trend Line Equation" is selected
    Then the trend line with R2 and equation is created
    When the equation text box is selected and right-clicked
    Then a context menu is displayed
    When "Delete R2" is selected
    Then R2 is deleted correctly
    When the equation text box is right-clicked again
    Then a context menu is displayed
    When "Position and Size" is selected
    Then the Position and Size dialog is displayed
    When changes are made and OK is clicked
    Then the changes are applied correctly

  Scenario: Test context menu can work well when select Data Series
    Given a new sc document with data and a chart
    And chart title, grid, and data series are added
    When a data series is selected
    Then the data series is selected correctly
    When the data series is right-clicked
    Then a context menu is displayed
    When "Create Trend Line" is selected
    Then the Trend Line dialog is displayed
    When changes are made and OK is clicked
    Then a trend line is created for the data series
    When the data series is selected and right-clicked again
    Then the context menu includes Format Trend Line and Delete Trend Line
    When "Create Trend Line Equation" is selected
    Then an equation is created
    When the data series is right-clicked again
    Then the context menu is displayed
    When "Create Mean Value Line" is selected
    Then a mean value line is added
    When the data series is right-clicked again
    Then the context menu is displayed
    When "Format Mean Value Line" is selected
    Then the Format Mean Value Line dialog is displayed
    When changes are made and OK is clicked
    Then the settings are applied
    When the data series is right-clicked again
    Then the context menu is displayed
    When "Create Y Error Bars" is selected
    Then the Y Error Bars dialog is displayed
    When changes are made and OK is clicked
    Then the settings are applied correctly
    When the data series is right-clicked again
    Then the context menu is displayed with delete options
    When "Format Y Error Bars" is selected
    Then the Error Bars dialog is displayed
    When changes are made and OK is clicked
    Then the changes are applied correctly
    When the data series is right-clicked and delete options are selected respectively
    Then the trend line, trend line equation, mean value line, and Y error bars are deleted successfully
