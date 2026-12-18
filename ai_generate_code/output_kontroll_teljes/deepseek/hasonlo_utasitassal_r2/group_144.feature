# Csoport: 144
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html

Feature: Chart Context Menu Functionality

  Background:
    Given a new spreadsheet document is created
    And input some data and create a chart
    And add chart title, grid, data series etc (all chart elements should be enabled)

  Scenario Outline: Test context menu functionality for selected chart elements
    Given one data series is selected
    When the user right-clicks on the data series
    Then a context menu should pop up
    When the user selects "<create_option>"
    Then "<element>" is created successfully
    When the user selects the "<element>" and right-clicks
    Then a context menu should pop up
    When the user selects "<format_option>"
    Then a "<dialog>" should pop up
    When the user makes some changes and clicks OK
    Then changes should be applied successfully
    When the user repeats the creation and selection steps
    Then select "Data Range"
    And a data range dialog should pop up
    When the user makes some changes
    Then changes should be applied to chart successfully

    Examples:
      | create_option              | element        | format_option             | dialog                     |
      | Create Y Error Bars        | Y Error Bars   | Format Y Error Bars       | Error Bars dialog          |
      | Create Mean Value Line     | Mean Value Line| Format Mean Value Line    | Mean value Line dialog     |
      | Create data label          | data label     | Format Data Labels        | Data Labels dialog         |

  Scenario: Test context menu for changing chart type via data label
    Given one data series is selected
    When the user right-clicks on the data series
    Then a context menu should pop up
    When the user selects "Create data label"
    Then data label is created successfully
    When the user selects the data label and right-clicks
    Then a context menu should pop up
    When the user selects "Format Data Labels"
    Then a Data Labels dialog should pop up
    When the user makes some changes and clicks OK
    Then Data Labels for selected data series should be changed successfully
    When the user repeats the selection step and selects "Chart Type"
    Then a Chart Type dialog should pop up
    When the user changes chart type and clicks OK
    Then chart type should be changed correctly
