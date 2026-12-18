# Csoport: 144
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html

Feature: Chart Context Menu Functionality

Background:
Given a new spreadsheet document
And input some data
And create a chart
And add chart title, grid, and data series with all chart elements enabled

Scenario: Test context menu can work well when select Y Error Bar
When I select one data series and click the right mouse button
Then the context menu pops up
When I select Create Y Error Bars
Then Y Error Bars are created successfully
When I select the Y Error Bars and right click the mouse
Then the context menu pops up
When I select Format Y Error Bars
Then the Error Bars dialog pops up
When I make some changes and click ok
Then changes are applied to the mean value line successfully
When I repeat the Y Error Bar creation and selection steps
And I select Data Range
Then the data range dialog pops up
When I make some changes
Then changes are applied to the chart successfully

Scenario: Test context menu can work well when select Mean value line
When I select one data series and click the right mouse button
Then the context menu pops up
When I select Create Mean Value Line
Then Mean Value Line is created successfully
When I select the mean value line and right click the mouse
Then the context menu pops up
When I select Format Mean Value Line
Then the Mean value Line dialog pops up
When I make some changes and click ok
Then changes are applied to the mean value line successfully
When I repeat the Mean Value Line creation and selection steps
And I select Data Range
Then the data range dialog pops up
When I make some changes
Then changes are applied to the chart successfully

Scenario: Test context menu can work well when select Legend
When I select one data series and click the right mouse button
Then the context menu pops up
When I select Create data label
Then the data label is created successfully
When I select one data label and right click the mouse
Then the context menu pops up
When I select Format Data Labels
Then the Data Labels dialog pops up
When I make some changes and click ok
Then Data Labels for the selected data series are changed successfully
When I select the data label and select Chart Type
Then the Chart Type dialog pops up
When I change the chart type and click OK
Then the chart type is changed correctly
