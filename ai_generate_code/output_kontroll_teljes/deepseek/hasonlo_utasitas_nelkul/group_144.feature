# Csoport: 144
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-736_Chart_ContextMenu_Y_Error_Bar.html
# Teszt: AOOTest-734_Chart_ContextMenu_MeanValue_Line.html
# Teszt: AOOTest-726_Chart_ContextMenu_Data_Lable.html

Feature: Chart Context Menu

  Scenario: AOOTest-736_Chart_ContextMenu_Y_Error_Bar
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select one data series and click Right mouse
    Then Pop up context menu
    When Select Create Y Error Bars
    Then Y Error Bars created successfully
    When Select the Y Error Bars and right click mouse
    Then Pop up context menu
    When Select Format Y Error Bars
    Then Pop up Error Bars dialog
    When Make some changes and click ok
    Then Changes applied to mean value line successfully.
    When Repeat step 4 and 5
    Then Select Data Range
    And Pop up data range dialog
    When Make some changes
    Then Changes applied to chart successfully

  Scenario: AOOTest-734_Chart_ContextMenu_MeanValue_Line
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select one data series and click Right mouse
    Then Pop up context menu
    When Select Create Mean Value Line
    Then Mean Value Line created successfully
    When Select the mean value line and right click mouse
    Then Pop up context menu
    When Select Format Mean Value Line
    Then Pop up Mean value Line dialog
    When Make some changes and click ok
    Then Changes applied to mean value line successfully.
    When Repeat step 4 and 5
    Then Select Data Range
    And Pop up data range dialog
    When Make some changes
    Then Changes applied to chart successfully

  Scenario: AOOTest-726_Chart_ContextMenu_Data_Lable
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select one data series and click Right mouse
    Then Pop up context menu
    When Select Create data label
    Then Create successfully
    When Select one data label and right click mouse
    Then Pop up context menu
    When Select Format Data Labels
    Then Pop up Data Labels dialog
    When Make some changes and click ok
    Then Data Labels for selected data series are changed successfully.
    When Repeat step 5, select Chart Type
    Then Pop Up Chart Type dialog
    When Change chart type and click OK
    Then Change chart type correctly
