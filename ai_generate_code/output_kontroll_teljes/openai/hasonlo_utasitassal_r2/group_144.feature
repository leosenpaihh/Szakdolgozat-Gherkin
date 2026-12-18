# Csoport: 144
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html

Feature: Chart Context Menu Functionality

  Background:
    Given a new sc document
    When I input some data and create a chart
    And I add chart title, grid, data series etc (All chart element should be enabled)

  Scenario Outline: Test context menu functionality for chart elements
    When I select one data series and click right mouse
    Then a pop up context menu should appear
    When I select "<Action>"
    Then "<Result>"

    Examples:
      | Action                         | Result                                                   |
      | Create Y Error Bars           | Y Error Bars created successfully                        |
      | Create Mean Value Line        | Mean Value Line created successfully                     |
      | Create data label              | Create successfully                                       |
    
  Scenario: Format Y Error Bars
    Given I select the Y Error Bars and right click mouse
    Then a pop up context menu should appear
    When I select Format Y Error Bars
    Then a pop up Error Bars dialog should appear
    When I make some changes and click ok
    Then changes applied to mean value line successfully
    When I repeat the previous steps
    Then I select Data Range
    And a pop up data range dialog should appear
    When I make some changes
    Then changes applied to chart successfully

  Scenario: Format Mean Value Line
    Given I select the mean value line and right click mouse
    Then a pop up context menu should appear
    When I select Format Mean Value Line
    Then a pop up Mean value Line dialog should appear
    When I make some changes and click ok
    Then changes applied to mean value line successfully
    When I repeat the previous steps
    Then I select Data Range
    And a pop up data range dialog should appear
    When I make some changes
    Then changes applied to chart successfully

  Scenario: Format Data Labels
    Given I select one data label and right click mouse
    Then a pop up context menu should appear
    When I select Format Data Labels
    Then a pop up Data Labels dialog should appear
    When I make some changes and click ok
    Then Data Labels for selected data series are changed successfully
    When I repeat the previous steps and select Chart Type
    Then a pop Up Chart Type dialog should appear
    When I change chart type and click OK
    Then change chart type correctly
