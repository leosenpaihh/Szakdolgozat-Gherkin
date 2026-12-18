# Csoport: 128
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-735_Chart_ContextMenu_TrendLine.html
# Teszt: AOOTest-729_Chart_ContextMenu_DataSeries_2.html

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document
And input data into the spreadsheet
And create a chart with title, grid, and data series

Scenario: Test context menu can work well when select Legend
When I select a data series
And I click the right mouse button
Then a context menu pops up
When I select Create Trend Line
Then a trend line is created successfully
When I select the trend line and right click
Then a context menu pops up
When I select Format Trend Line
Then the Format Trend Line dialog appears
And I make changes and click OK
Then the changes are applied to the trend line successfully
When I select Create Trend Line Equation
Then the equation is created correctly
When I select the trend line and right click
When I select Format Trend Line Equation
Then the Format Trend Line Equation dialog appears
And I make changes and click OK
Then the settings are applied correctly
When I select the trend line and right click
When I select Delete Trend Line Equation
Then the equation is deleted correctly
When I select the trend line and right click
When I select Create R2 and Trend Line Equation
Then the trend line and R2 are created
When I select the equation text box and right click
Then a context menu pops up
When I select Delete R2
Then R2 is deleted correctly
When I select the equation text box and right click
When I select Position and Size
Then the Position and Size dialog appears
And I make changes and click OK
Then the changes are applied correctly

Scenario: Test context menu can work well when select Data Series
When I select data series
Then the chart area is selected
When I right click
Then a context menu pops up
When I select Create Trend Line
Then the Trend Line dialog appears
And I make changes and click OK
Then a trend line is created for the data series
When I select the data series again and right click
Then the context menu pops up with Format Trend Line and Delete Trend Line options
When I select Create Trend Line Equation
Then an equation is created
When I select the data series again and right click
When I select Create Mean Value Line
Then a Mean Value line is added
When I select the data series again and right click
When I select Format Mean Value Line
Then the Mean Value Line dialog appears
And I make changes and click OK
Then the settings are applied
When I select the data series again and right click
When I select Create Y Error Bars
Then the Y Error Bars dialog appears
And I make changes and click OK
Then the settings are applied correctly
When I select the data series again and right click
When I select Format Y Error Bars
Then the Error bars dialog appears
And I make changes and click OK
Then the changes are applied correctly
When I select the data series again and right click
And I select Delete Trend Line
And I select Delete Trend Line Equation
And I select Delete Mean Value Line
And I select Delete Y Error Bars
Then the elements are deleted successfully
