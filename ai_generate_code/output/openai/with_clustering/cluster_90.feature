# Cluster: 90
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Chart Refresh Functionality

  Background:
    Given the application is launched and a document is created

  Scenario Outline: Refreshing charts and verifying results
    When <action>
    Then <expected_result>
    
  Examples:
    | action                                                                                     | expected_result                      |
    | Input some data in several columns and rows                                               |                                      |
    | Select sample data and create a chart                                                    |                                      |
    | Modify the data source                                                                    | Chart refreshed correctly            |
    | Modify the data range                                                                     | Chart refreshed correctly            |
    | Double click chart, enter edit mode                                                       |                                      |
    | From context select chart type                                                            |                                      |
    | Change chart type (among same type, but different chart)                                  | Chart can change correctly           |
    | Press undo                                                                                | Undo correctly                       |
    | Press redo                                                                                | Redo correctly                       |
    | Repeat step 5-8, but select different chart category                                      | result is correct.                  |

  Scenario Outline: Creating and modifying chart in Text Document
    When <action>
    Then <expected_result>
    
  Examples:
    | action                                                                                     | expected_result                      |
    | Create a chart in Text Document, from main menu click 'Insert-)Object-)Chart'           |                                      |
    | Select a chart type and click ok                                                          | Chart created correctly              |
    | Double click the chart, and from context menu select chart data                           | Chart data dialog pop up            |
    | Modify the data, such as insert or delete a row, click Ok                                 | Chart refreshed correctly            |
    | Press undo                                                                                | Undo correctly                       |
    | Press redo                                                                                | Redo correctly                       |
    | Double click chart, enter edit mode                                                       |                                      |
    | From context select chart type                                                            |                                      |
    | Change chart type (among same type, but different chart)                                  | Chart can change correctly           |
    | Press undo                                                                                | Undo correctly                       |
    | Press redo                                                                                | Redo correctly                       |
    | Repeat step 5-8, but select different chart category                                      | result is correct.                  |