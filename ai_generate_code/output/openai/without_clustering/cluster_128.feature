# Cluster: 128
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-735_Chart_ContextMenu_TrendLine.html
Feature: Test context menu for Trend Line in chart

  Background:
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)

  Scenario: Verify context menu operations for Trend Line
    When Select one data series and click Right mouse
    Then Pop up context menu
    When Select Create Trend Line
    Then Trend line created successfully
    When Select the trend line and right click mouse
    Then Pop up context menu
    When Select Format Trend Line
    Then Pop up Trend Line dialog
    When Make some changes and click ok
    Then Changes applied to trend line successfully
    When Select Create Trend Line Equation
    Then Equation is created correctly
    When Select the trend line and right click mouse
    Then Check the context menu, change to below
    When Select Format Trend Line Equation
    Then Pop up below picture
    When Make some changes and click OK
    Then Setting applied correctly
    When Select Delete Trend Line Equation
    Then Delete correctly
    When Select Create R2 and Trend Line Equation
    Then Trend line like below is created
    When Select the Equation text box, and Right click mouse
    Then Pop up context menu
    When Select Delete R2
    Then R2 is delete correctly
    When Select Position and Size
    Then Pop up Position and Size dialog
    When Make some changes and click ok
    Then Changes applied correctly

# Source: AOOTest-729_Chart_ContextMenu_DataSeries_2.html
Feature: Test context menu for Data Series

  Background:
    Given a new document is created
    And some data is inputted
    And a chart is created

  Scenario: Context menu functions correctly for Data Series
    When the chart title, grid, and data series are added
    And the data series is selected
    Then the chart area is selected correctly

    When the user right-clicks the mouse
    Then a context menu is displayed

    When "Create Trend Line" is selected
    Then the trend line dialog pops up

    When changes are made and "Ok" is clicked
    Then the trend line is created for this data series

    When the data series is selected again and the user right-clicks the mouse
    Then "Format Trend Line" and "Delete Trend Line" options are displayed

    When "Create Trend Line Equation" is selected
    Then an equation is created

    When the previous step is repeated
    Then the context menu is displayed

    When "Create Mean Value Line" is selected
    Then the mean value line is added

    When the previous step is repeated
    Then the context menu is displayed

    When "Format Mean Value Line" is selected
    Then a dialog pops up

    When changes are made and "Ok" is clicked
    Then the settings are applied

    When the previous step is repeated
    Then the context menu is displayed

    When "Create Y Error Bars" is selected
    Then a dialog pops up

    When changes are made and "Ok" is clicked
    Then the settings are applied correctly

    When the previous step is repeated
    Then the context menu is displayed

    When "Format Y Error Bars" is selected
    Then an error bars dialog pops up

    When changes are made and "Ok" is clicked
    Then the changes are applied correctly

    When the context menu is displayed and "Delete Trend Line", "Delete Trend Line Equation", "Delete Mean Value Line", "Delete Y Error Bars" are selected respectively
    Then deletion is successful

