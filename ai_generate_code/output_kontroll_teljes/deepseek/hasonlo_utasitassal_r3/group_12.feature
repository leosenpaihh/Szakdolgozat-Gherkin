# Csoport: 12
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu

  Scenario Outline: Test context menu can work well when select chart data point
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select chart data point
    Then Chart point is select correctly
    When Right click mouse
    Then Pop up context menu (If chart is not 3D type, 3D view will not display)
    When Select Format Data Point
    Then Data Point dialog is pop up
    When Make some setting on Data Point dialog and click ok
    Then Setting applied to select column correctly
    When Repeat step 3 and step 4
    And Select Create Single Data Label
    Then Data Label is created for the select data point
    When Select the data point which select in step3 again, right click mouse
    Then Pop up context menu with Delete Single Data Label option
    When Select Format Single Data Label
    Then Pop up dialog
    When Make some changes and click ok
    Then Setting is applied correctly
    When Repeat step 9
    And Select Delete Single Data Label
    Then Data Label deleted correctly
    When Repeat step 9
    And Select Reset Data Point
    Then Data point reset correctly

  Scenario Outline: Test context menu can work well when select Data Series
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)
    When Select data series
    Then Chart area is select correctly
    When Right click mouse
    Then Pop up context menu (If chart is not 3D type, 3D view will not display)
    When Select Format Data Series
    Then Data Series dialog is pop up
    When Make some setting on this dialog and click ok
    Then Setting applied to select Data Series correctly
    When Select one data series in Legend area
    Then Series is selected
    When Right click mouse
    Then Pop up context menu
    When Select Format Data Series
    Then Pop up Data Series dialog
    When Make some setting on this dialog
    Then Setting applied correctly
    When Repeat step 3 and Step 4
    And Select Create Data Labels
    Then Data label is create for the selected data series
    When Select the data series which selected in step 11 again and right click mouse
    Then Pop up menu with Delete Data labels option added
