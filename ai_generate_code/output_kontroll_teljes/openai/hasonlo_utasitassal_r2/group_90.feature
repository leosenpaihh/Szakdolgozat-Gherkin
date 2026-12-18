# Csoport: 90
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Chart Refresh Functionality

  Background:
    Given the application is launched

  Scenario Outline: Verify chart refresh and editing functionalities
    When <action>
    Then <result>

    Examples:
      | action                                                                 | result                       |
      | create a SC document                                                    |                            |
      | input some data in several columns and rows                             |                            |
      | select sample data and create a chart                                   |                            |
      | modify the data source                                                  | Chart refreshed correctly    |
      | modify the data range                                                   | Chart refreshed correctly    |
      | double click chart, enter edit mode                                     |                            |
      | select chart type from context                                          |                            |
      | change chart type (among same type, but different chart)               | Chart can change correctly    |
      | press undo                                                              | Undo correctly               |
      | press redo                                                              | Redo correctly               |
      | repeat step 5-8, but select different chart category                    | result is correct            |

  Scenario Outline: Creating and modifying a chart in a Text Document
    When <action>
    Then <result>

    Examples:
      | action                                                                 | result                       |
      | create a chart in Text Document, from main menu click 'Insert-)Object-)Chart' |                            |
      | select a chart type and click ok                                        | Chart created correctly       |
      | double click the chart, and from context menu select chart data        | Chart data dialog pop up     |
      | modify the data, such as insert or delete a row, click Ok              | Chart refreshed correctly     |
      | press undo                                                              | Undo correctly               |
      | press redo                                                              | Redo correctly               |
      | double click chart, enter edit mode                                     |                            |
      | select chart type from context                                          |                            |
      | change chart type (among same type, but different chart)               | Chart can change correctly    |
      | press undo                                                              | Undo correctly               |
      | press redo                                                              | Redo correctly               |
      | repeat step 5-8, but select different chart category                    | result is correct            |
