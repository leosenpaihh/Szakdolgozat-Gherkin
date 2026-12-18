# Csoport: 12
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Functionality

  Background: 
    Given a new document is created
    And some data is inputted to create a chart
    And chart title, grid, and data series are added

  Scenario Outline: Test context menu functionality on chart elements
    Given <step1>
    When <step2>
    Then <step3>
    And <step4>
    And <step5>
    And <step6>
    And <step7>
    And <step8>
    And <step9>
    And <step10>
    And <step11>
    And <step12>
    And <step13>
    And <step14>
  
  Examples:
    | step1                                           | step2                                              | step3                                                       | step4                                                            | step5                                                      | step6                                           | step7                                          | step8                                                | step9                                             | step10                                                   | step11                                        | step12                                              | step13                                                      | step14                       |
    | New a sc document, input some data and create a chart                  | Select chart data point                                       | Chart point is selected correctly.                            | Right click mouse                                                 | Pop up context menu like below: (If chart is not 3D type, 3D view will not display) | Select Format Data Point                  | Data Point dialog is pop up            | Make some setting on Data Point dialog and click ok | Setting applied to select column correctly. | Select Create Single Data Label                  | Data Label is created for the select data point | Select the data point which was selected in step 3 again, right click mouse | Pop up context menu like below: check: There is  | Select Format Single Data Label | Pop up below dialog      | Make some changes and click ok                                      | Setting is applied correctly                               | Select Delete Single Data Label          | Data Label deleted correctly                 | Select Reset Data Point | Data point reset correctly.                |
    | New a sc document, input some data and create a chart                  | Select data series                                           | Chart area is selected correctly.                              | Right click mouse                                                 | Pop up context menu like below: (If chart is not 3D type, 3D view will not display) | Select Format Data Series                   | Data Series dialog is pop up             | Make some setting on this dialog and click ok                  | Setting applied to select Data Series correctly.           | Select one data series in Legend area         | Select as below picture                                      | Right click mouse                                           | Pop up below context menu               | Select Format Data Series                 | Pop up Data Series dialog                              | Make some setting on this dialog                                      | Setting applied correctly                                       | Select Create Data Labels                      | Data label is created for the selected data series | Select the data series which was selected in step 11 again and right click mouse | Pop up menu like below: There is Delete Data labels added. |
