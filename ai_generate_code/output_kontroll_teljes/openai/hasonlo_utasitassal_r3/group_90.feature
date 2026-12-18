# Csoport: 90
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Chart Refresh Functionality

  Background:
    Given the application is launched
    And a SC document is created

  Scenario Outline: Chart refresh actions and validations
    When <action_1>
    Then <expected_result_1>
    And <action_2>
    Then <expected_result_2>
    And <action_3>
    Then <expected_result_3>
    And <action_4>
    Then <expected_result_4>
    And <action_5>
    Then <expected_result_5>
    And <action_6>
    Then <expected_result_6>

  Examples:
    | action_1                                                     | expected_result_1          | action_2                                                       | expected_result_2          | action_3                                                       | expected_result_3          | action_4                                                     | expected_result_4           | action_5              | expected_result_5 | action_6                                                  | expected_result_6                 |
    | Input some data in several columns and rows                |                            | Select sample data and create a chart                          |                            | Modify the data source                                       | Chart refreshed correctly  | Modify the data range                                         | Chart refreshed correctly     | Double click chart     |                    | From context select chart type                          |                            |
    | Create a chart in Text Document, from main menu click 'Insert-)Object-)Chart' |                            | Select a chart type and click ok                               | Chart created correctly    | Double click the chart, and from context menu select chart data | Chart data dialog pop up   | Modify the data, such as insert or delete or row, click Ok | Chart refreshed correctly | Press undo            | Undo correctly   | Press redo                                              | Redo correctly                     |
    | Repeat step 5-8, but select different chart category        | result is correct.        |                                                              |                            |                                                              |                            |                                                              |                               |                      |                    |                                                              |                            |
