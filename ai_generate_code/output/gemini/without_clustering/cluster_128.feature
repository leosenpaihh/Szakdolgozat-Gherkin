# Cluster: 128
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-735_Chart_ContextMenu_TrendLine.html
Feature: Chart Context Menu Trend Line Functionality

  Background:
    Given a new document is created
    And input data is provided
    And a chart is created with all elements enabled including title, grid, and data series

  Scenario: Verify trend line and equation context menu operations
    Given a data series is selected
    When the user right-clicks on the data series
    And selects Create Trend Line
    Then a trend line is created successfully
    When the user right-clicks on the trend line
    And selects Format Trend Line
    Then the Format Trend Line dialog is displayed
    When the user makes changes and clicks OK
    Then the changes are applied to the trend line successfully
    When the user right-clicks on the trend line
    And selects Create Trend Line Equation
    Then the trend line equation is created correctly
    When the user right-clicks on the trend line
    And selects Format Trend Line Equation
    Then the Format Trend Line Equation dialog is displayed
    When the user makes changes and clicks OK
    Then the settings are applied correctly
    When the user right-clicks on the trend line
    And selects Delete Trend Line Equation
    Then the equation is deleted correctly
    When the user right-clicks on the trend line
    And selects Create R2 and Trend Line Equation
    Then the R2 and trend line equation are created correctly
    When the user right-clicks on the equation text box
    And selects Delete R2
    Then the R2 is deleted correctly
    When the user right-clicks on the equation text box
    And selects Position and Size
    Then the Position and Size dialog is displayed
    When the user makes changes and clicks OK
    Then the changes are applied correctly

# Source: AOOTest-729_Chart_ContextMenu_DataSeries_2.html
Feature: Chart Context Menu Data Series

Scenario: Test context menu can work well when select Data Series
Given a new spreadsheet document
And I input data and create a chart
And I add chart title, grid, and data series
When I select the data series
Then the chart area should be selected correctly
When I right click the mouse
Then a context menu should be displayed
When I select Create Trend Line
Then the Trend Line dialog should pop up
When I make changes and click Ok
Then a trend line should be created for the data series
When I select the data series again and right click
Then the context menu should display Format Trend Line and Delete Trend Line
When I select Create Trend Line Equation
Then an equation should be created
When I select the data series again and right click
Then the context menu should display the trend line options
When I select Create Mean Value Line
Then a Mean Value line should be added
When I select the data series again and right click
Then the context menu should display the mean value options
When I select Format Mean Value Line
Then the Format Mean Value Line dialog should pop up
When I make changes and click Ok
Then the setting should be applied
When I select the data series again and right click
When I select Create Y Error Bars
Then the Y Error Bars dialog should pop up
When I make changes and click Ok
Then the setting should be applied correctly
When I select the data series again and right click
Then the context menu should display the relevant options
When I select Format Y Error Bars
Then the Error Bars dialog should pop up
When I make changes and click Ok
Then the changes should be applied correctly
When I select the data series again and right click
And I select Delete Trend Line, Delete Trend Line Equation, Delete Mean Value Line, and Delete Y Error Bars respectively
Then all items should be deleted successfully

