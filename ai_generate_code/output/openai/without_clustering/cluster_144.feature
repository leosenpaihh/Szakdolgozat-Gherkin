# Cluster: 144
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
Feature: Chart Context Menu Y Error Bar

  Background:
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)

  Scenario: Test context menu can work well when select Y Error Bar
    When Select one data series and click Right mouse
    Then Pop up context menu
    When Select Create Y Error Bars
    Then Y Error Bars created successfully
    When Select the Y Error Bars and right click mouse
    Then Pop up context menu
    When Select Format Y Error Bars
    Then Pop up Error Bars dialog
    When Make some changes and click ok
    Then Changes applied to mean value line successfully
    When Repeat step 4 and 5
    When Select Data Range
    Then Pop up data range dialog
    When Make some changes
    Then Changes applied to chart successfully

# Source: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
Feature: Chart Context Menu Mean Value Line

  Background:
    Given a new document is created
    And some data is inputted
    And a chart is created
    And chart title, grid, and data series are added

  Scenario: Test context menu can work well when selecting Mean value line
    When a data series is selected and the right mouse button is clicked
    Then a context menu pops up
    When "Create Mean Value Line" is selected
    Then the Mean Value Line is created successfully
    When the mean value line is selected and the right mouse button is clicked
    Then a context menu pops up
    When "Format Mean Value Line" is selected
    Then the Mean Value Line dialog pops up
    When changes are made and "OK" is clicked
    Then changes are applied to the mean value line successfully
    When steps 4 and 5 are repeated
    When "Select Data Range" is chosen
    Then the data range dialog pops up
    When changes are made
    Then changes are applied to the chart successfully

# Source: AOOTest-726_Chart_ContextMenu_Data_Lable.html
Feature: Test context menu functionality for chart data labels

  Background: 
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)

  Scenario: Create and format data labels from context menu
    When Select one data series and click Right mouse
    Then Pop up context menu is displayed
    And Select Create data label
    Then Create successfully

    When Select one data label and right click mouse
    Then Pop up context menu is displayed
    And Select Format Data Labels
    Then Pop up Data Labels dialog is displayed
    And Make some changes and click ok
    Then Data Labels for selected data series are changed successfully.

    When Repeat step 5, select Chart Type
    Then Pop Up Chart Type dialog is displayed
    And Change chart type and click OK
    Then Change chart type correctly

