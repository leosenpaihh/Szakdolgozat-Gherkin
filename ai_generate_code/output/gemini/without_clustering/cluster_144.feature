# Cluster: 144
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
Feature: Test context menu can work well when select Y Error Bar

  Scenario: Verify Y Error Bar context menu functionality
    Given a new spreadsheet document with input data
    And a chart created with title, grid, and data series enabled
    When I select a data series and right click
    Then a context menu should pop up
    When I select Create Y Error Bars
    Then Y Error Bars should be created successfully
    When I select the Y Error Bars and right click
    Then a context menu should pop up
    When I select Format Y Error Bars
    Then an Error Bars dialog should pop up
    When I make changes and click ok
    Then changes should be applied to the mean value line successfully
    When I select the Y Error Bars and right click
    And I select Data Range
    Then a data range dialog should pop up
    When I make changes
    Then changes should be applied to the chart successfully

# Source: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
Feature: Chart Context Menu Mean Value Line

  Scenario: Test context menu can work well when select Mean value line
    Given a new spreadsheet document with input data
    And a chart created with all chart elements enabled including title and grid
    When I select a data series and right click
    Then a context menu pops up
    When I select Create Mean Value Line
    Then the Mean Value Line is created successfully
    When I select the mean value line and right click
    Then a context menu pops up
    When I select Format Mean Value Line
    Then the Mean Value Line dialog appears
    When I make changes and click ok
    Then the changes are applied to the mean value line successfully
    When I select the mean value line and right click
    And I select Data Range
    Then the data range dialog appears
    When I make changes
    Then the changes are applied to the chart successfully

# Source: AOOTest-726_Chart_ContextMenu_Data_Lable.html
Feature: Chart Context Menu Data Label Functionality

  Scenario: Test context menu works correctly when selecting Legend and Data Labels
    Given a new spreadsheet document is created
    And some data is input and a chart is created
    And all chart elements including title, grid, and data series are enabled
    When I select one data series and right-click
    Then a context menu should pop up
    When I select Create data label
    Then data labels are created successfully
    When I select one data label and right-click
    Then a context menu should pop up
    When I select Format Data Labels
    Then the Format Data Labels dialog should open
    And I make changes and click OK
    Then the Data Labels for the selected data series should be updated
    When I select Chart Type from the context menu
    Then the Chart Type dialog should open
    And I change the chart type and click OK
    Then the chart type should be updated correctly

