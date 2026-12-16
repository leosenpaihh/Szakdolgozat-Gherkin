# Cluster: 12
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Chart Context Menu Functionality

  Background:
    Given a new sc document 
    And input some data 
    And create a chart 
    And add chart title, grid, data series etc (All chart element should be enabled)

  Scenario Outline: Test context menu functionality
    Given <step1>
    When <step2>
    Then <expectedResult>

    Examples:
      | step1                               | step2                                                                                            | expectedResult                                      |
      | Select chart data point             | Right click mouse                                                                                | Pop up context menu as expected                     |
      | Select Format Data Point             | Make some setting on Data Point dialog and click ok                                            | Setting applied to select column correctly          |
      | Select Create Single Data Label      | Select the data point which selected in step3 again, right click mouse                         | Pop up context menu with expected options           |
      | Select Format Single Data Label      | Make some changes and click ok                                                                   | Setting is applied correctly                        |
      | Select Delete Single Data Label      | Repeat step 9                                                                                   | Data Label deleted correctly                         |
      | Select Reset Data Point              |                                                                                                  | Data point reset correctly                           |
      | Select data series                   | Right click mouse                                                                                | Pop up context menu as expected                     |
      | Select Format Data Series            | Make some setting on this dialog and click ok                                                  | Setting applied to select Data Series correctly      |
      | Select Create Data Labels            | Select the data series which selected in step11 again and right click mouse                    | Pop up menu with Delete Data Labels option present   |