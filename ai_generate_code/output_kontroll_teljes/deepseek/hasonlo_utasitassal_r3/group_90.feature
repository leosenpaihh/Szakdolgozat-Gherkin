# Csoport: 90
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Chart Refresh

  Scenario Outline: Refresh chart after modifying data source or range
    Given launch application and create a SC document
    And input some data in several columns and rows
    And select sample data and create a chart
    When modify the <modification>
    Then chart refreshed correctly

    Examples:
      | modification   |
      | data source    |
      | data range     |

  Scenario Outline: Change chart type and undo/redo
    Given a chart exists in the document
    When double click chart to enter edit mode
    And from context select chart type
    And change chart type within same type but different chart in <category> category
    Then chart can change correctly
    When press undo
    Then undo correctly
    When press redo
    Then redo correctly

    Examples:
      | category    |
      | column      |
      | bar         |
      | pie         |
      | line        |

  Scenario: Create chart in text document and refresh
    Given create a chart in Text Document from main menu Insert Object Chart
    When select a chart type and click ok
    Then chart created correctly
    When double click the chart and from context menu select chart data
    Then chart data dialog pop up
    When modify the data such as insert or delete a row and click Ok
    Then chart refreshed correctly
    When press undo
    Then undo correctly
    When press redo
    Then redo correctly

  Scenario Outline: Change chart type and undo/redo in text document
    Given a chart exists in the text document
    When double click chart to enter edit mode
    And from context select chart type
    And change chart type within same type but different chart in <category> category
    Then chart can change correctly
    When press undo
    Then undo correctly
    When press redo
    Then redo correctly

    Examples:
      | category    |
      | column      |
      | bar         |
      | pie         |
      | line        |
