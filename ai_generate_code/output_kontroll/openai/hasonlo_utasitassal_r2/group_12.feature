# Csoport: 12
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Functionality

  Background:
    Given New a sc document, input some data and create a chart
    And Add chart title, grid, data series etc (All chart element should be enable)

  Scenario Outline: Test context menu functionality for chart elements
    When <action>
    Then <result>

  Examples:
    | action                                                             | result                                                             |
    | Select chart data point                                            | Chart point is select correctly. Like below picture               |
    | Right click mouse                                                  | Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display) |
    | Select Format Data Point                                           | Data Point dialog is pop up                                        |
    | Make some setting on Data Point dialog and click ok               | Setting applied to select column correctly.                        |
    | Select Create Single Data Label                                     | Data Label is created for the select data point                   |
    | Select the data point which select in step 3 again, right click mouse | Pop up context menu like below: check: There is                  |
    | Select Format Single Data Label                                     | Pop up below dialog                                               |
    | Make some changes and click ok                                     | Setting is applied correctly                                       |
    | Select Delete Single Data Label                                     | Data Label deleted correctly                                       |
    | Select Reset Data Point                                            | Data point reset correctly.                                       |

  Scenario Outline: Test context menu functionality for data series
    When <action>
    Then <result>

  Examples:
    | action                                                             | result                                                             |
    | Select data series                                                 | Chart area is select correctly. Like below picture                |
    | Right click mouse                                                  | Pop up context menu Like below picture. (If chart is not 3D type, 3D view will not display) |
    | Select Format Data Series                                           | Data Series dialog is pop up                                       |
    | Make some setting on this dialog and click ok                     | Setting applied to select Data Series correctly.                  |
    | Select one data series in Legend area                              | Select as below picture                                            |
    | Right click mouse                                                  | Pop up below context menu                                          |
    | Select Format Data Series                                           | Pop up Data Series dialog                                          |
    | Make some setting on this dialog                                   | Setting applied correctly                                          |
    | Select Create Data Labels                                           | Data label is created for the selected data series                |
    | Select the data series which selected in step 11 again and right click mouse | Pop up menu like below. There is Delete Data labels is added. |
