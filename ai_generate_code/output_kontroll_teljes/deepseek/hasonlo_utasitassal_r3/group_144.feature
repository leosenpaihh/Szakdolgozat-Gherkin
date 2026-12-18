# Csoport: 144
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html

Feature: Chart Context Menu Operations

  Background:
    Given a new sc document with data and a chart is created
    And chart title, grid, and data series are added with all chart elements enabled
    And one data series is selected and right-clicked to show the context menu

  Scenario Outline: Context menu works correctly when selecting <element>
    When the user selects "<create_option>"
    Then "<element>" is created successfully
    When the user selects the "<element>" and right-clicks the mouse
    Then the context menu pops up
    When the user selects "<format_option>"
    Then the "<dialog_name>" dialog pops up
    When the user makes changes and clicks OK
    Then changes are applied to the "<element>" successfully

    Examples:
      | element          | create_option             | format_option                | dialog_name                    |
      | Y Error Bars     | Create Y Error Bars       | Format Y Error Bars          | Error Bars                     |
      | Mean Value Line  | Create Mean Value Line    | Format Mean Value Line       | Mean value Line                |
      | Data Labels      | Create data label         | Format Data Labels           | Data Labels                    |

  Scenario: Data range can be modified via context menu for Y Error Bars and Mean Value Line
    Given the "Y Error Bars" or "Mean Value Line" is created and selected
    When the user right-clicks and selects "Data Range"
    Then the data range dialog pops up
    When the user makes changes and clicks OK
    Then changes are applied to the chart successfully

  Scenario: Chart type can be changed via context menu for Data Labels
    Given a data label is created and selected
    When the user right-clicks and selects "Chart Type"
    Then the Chart Type dialog pops up
    When the user changes the chart type and clicks OK
    Then the chart type is changed correctly
