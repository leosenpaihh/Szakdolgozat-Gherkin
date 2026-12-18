# Csoport: 144
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html

Feature: Chart Context Menu Functionality

  Background:
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enabled)

  Scenario Outline: Test context menu for creating and formatting chart elements
    When Select one data series and click Right mouse
    Then Pop up context menu
    When Select <Action>
    Then <Result>
    When Select the <Element> and right click mouse
    Then Pop up context menu
    When Select Format <Element>
    Then Pop up <Element> dialog
    When Make some changes and click ok
    Then Changes applied to <Element> successfully
    When Repeat step 4 and 5
    When Select Data Range
    Then Pop up data range dialog
    When Make some changes
    Then Changes applied to chart successfully

  Examples:
    | Action                     | Result                                   | Element             |
    | Create Y Error Bars       | Y Error Bars created successfully        | Y Error Bars        |
    | Create Mean Value Line    | Mean Value Line created successfully     | Mean Value Line     |
    | Create data label          | Create successfully                      | Data Labels         |
