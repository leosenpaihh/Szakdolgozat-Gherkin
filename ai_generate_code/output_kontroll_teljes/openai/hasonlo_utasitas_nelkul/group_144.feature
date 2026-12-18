# Csoport: 144
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html

Feature: Chart Context Menu Functionality

  Background:
    Given a new sc document
    And input some data and create a chart
    And add chart title, grid, data series etc (All chart element should be enabled)

  Scenario: Test context menu can work well when select Y Error Bar
    When I select one data series and click right mouse
    Then a context menu pops up
    When I select Create Y Error Bars
    Then Y Error Bars are created successfully
    When I select the Y Error Bars and right click mouse
    Then a context menu pops up
    When I select Format Y Error Bars
    Then an Error Bars dialog pops up
    When I make some changes and click ok
    Then changes are applied to mean value line successfully
    When I repeat the previous two steps
    When I select Data Range
    Then a data range dialog pops up
    When I make some changes
    Then changes are applied to chart successfully

  Scenario: Test context menu can work well when select Mean value line
    When I select one data series and click right mouse
    Then a context menu pops up
    When I select Create Mean Value Line
    Then Mean Value Line is created successfully
    When I select the mean value line and right click mouse
    Then a context menu pops up
    When I select Format Mean Value Line
    Then a Mean value Line dialog pops up
    When I make some changes and click ok
    Then changes are applied to mean value line successfully
    When I repeat the previous two steps
    When I select Data Range
    Then a data range dialog pops up
    When I make some changes
    Then changes are applied to chart successfully

  Scenario: Test context menu can work well when select Legend
    When I select one data series and click right mouse
    Then a context menu pops up
    When I select Create data label
    Then data label is created successfully
    When I select one data label and right click mouse
    Then a context menu pops up
    When I select Format Data Labels
    Then a Data Labels dialog pops up
    When I make some changes and click ok
    Then Data Labels for selected data series are changed successfully
    When I repeat the previous step, select Chart Type
    Then a Chart Type dialog pops up
    When I change chart type and click OK
    Then chart type is changed correctly
