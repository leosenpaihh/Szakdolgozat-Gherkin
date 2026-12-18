# Csoport: 12
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-727_Chart_ContextMenu_DataPoint.html
# Teszt: AOOTest-728_Chart_ContextMenu_DataSeries.html

Feature: Chart Context Menu Functionality

  Background: 
    Given a new document is created
    And data is input to create a chart
    And chart title, grid, and data series are added

  Scenario Outline: Test context menu for chart elements
    Given "<Step1>"
    When "<Step2>"
    Then "<ExpectedResult>"

  Examples:
    | Step1                                                    | Step2                                                | ExpectedResult                                    |
    | Select chart data point                                  | Right click mouse                                    | Pop up context menu appears                       |
    | Right click mouse                                        | Select Format Data Point                             | Data Point dialog is pop up                      |
    | Select Format Data Point                                 | Make some setting on Data Point dialog and click ok | Setting applied to select column correctly       |
    | Select data point again                                  | Right click mouse                                    | Pop up context menu appears                       |
    | Select Create Single Data Label                          |                                                      | Data Label is created for the select data point   |
    | Select data point again                                  | Right click mouse                                    | Pop up context menu appears                       |
    | Select Format Single Data Label                          | Make some changes and click ok                       | Setting is applied correctly                      |
    | Select Delete Single Data Label                          |                                                      | Data Label deleted correctly                      |
    | Select Reset Data Point                                  |                                                      | Data point reset correctly                        |

  Scenario Outline: Test context menu for data series
    Given "<Step1>"
    When "<Step2>"
    Then "<ExpectedResult>"

  Examples:
    | Step1                                                    | Step2                                                | ExpectedResult                                    |
    | Select data series                                       | Right click mouse                                    | Pop up context menu appears                       |
    | Right click mouse                                        | Select Format Data Series                            | Data Series dialog is pop up                     |
    | Select one data series in Legend area                   | Right click mouse                                    | Pop up context menu appears                       |
    | Select Format Data Series                                | Make some setting on this dialog                    | Setting applied correctly                         |
    | Select Create Data Labels                                |                                                      | Data label is created for the selected data series |
    | Select data series again                                 | Right click mouse                                    | Pop up context menu appears                       |
