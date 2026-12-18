# Csoport: 128
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Chart Context Menu Functionality

  Background:
    Given a new sc document is created
    And some data is input and a chart is created
    And chart title, grid, data series etc. are enabled

  Scenario: Test context menu can work well when selecting Legend
    When I select one data series and right click
    Then a context menu should pop up
    When I select "Create Trend Line"
    Then the trend line should be created successfully
    When I select the trend line and right click
    Then a context menu should pop up
    When I select "Format Trend Line"
    Then a Trend Line dialog should pop up
    When I make some changes and click OK
    Then the changes should be applied to the trend line successfully
    When I repeat selecting the trend line and right click, then select "Create Trend Line Equation"
    Then the equation should be created correctly
    When I repeat selecting the trend line and right click
    Then I should see the updated context menu
    When I select "Format Trend Line Equation"
    Then a dialog should pop up
    When I make some changes and click OK
    Then the settings should be applied correctly
    When I repeat the selection and select "Delete Trend Line Equation"
    Then it should be deleted correctly
    When I repeat selecting the trend line and select "Create R2 and Trend Line Equation"
    Then the trend line should be created as expected
    When I select the equation text box and right click
    Then a context menu should pop up
    When I select "Delete R2"
    Then R2 should be deleted correctly
    When I repeat selecting the equation text box and right click
    Then I should see the context menu
    When I select "Position and Size"
    Then a Position and Size dialog should pop up
    When I make some changes and click OK
    Then the changes should be applied correctly

  Scenario: Test context menu can work well when selecting Data Series
    When I select a data series
    Then the chart area should be selected correctly
    When I right click
    Then a context menu should pop up
    When I select "Create Trend Line"
    Then a Trend Line dialog should pop up
    When I make some changes and click OK
    Then the trend line should be created for this data series
    When I select the data series again and right click
    Then the context menu should include "Format Trend Line" and "Delete Trend Line"
    When I select "Create Trend Line Equation"
    Then an equation should be created
    When I repeat selecting the data series and right click
    Then I should see the context menu 
    When I select "Create Mean Value Line"
    Then a Mean Value line should be added
    When I repeat selecting the data series and right click
    Then I should see the updated context menu
    When I select "Format Mean Value Line"
    Then a dialog should pop up
    When I make some changes and click OK
    Then the settings should be applied
    When I repeat selecting the data series and right click
    Then I should see the context menu
    When I select "Create Y Error Bars"
    Then a dialog should pop up
    When I make some changes and click OK
    Then the settings should be applied correctly
    When I repeat selecting the data series and right click
    Then I should see the context menu 
    When I select "Format Y Error Bars"
    Then a dialog should pop up
    When I make some changes and click OK
    Then the changes should be applied correctly
    When I repeat selecting the data series and right click to select "Delete Trend Line"
    And "Delete Trend Line Equation"
    And "Delete Mean Value Line"
    And "Delete Y Error Bars"
    Then all should be deleted successfully
