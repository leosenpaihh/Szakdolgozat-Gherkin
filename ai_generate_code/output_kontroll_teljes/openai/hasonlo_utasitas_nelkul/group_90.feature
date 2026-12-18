# Csoport: 90
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Chart Refresh Functionality

  Background:
    Given the application is launched
    And a new SC document is created

  Scenario: Refreshing chart data in a spreadsheet
    When input some data in several columns and rows
    And select sample data and create a chart
    And modify the data source
    Then the chart should be refreshed correctly
    And modify the data range
    Then the chart should be refreshed correctly
    And double click the chart to enter edit mode
    And from the context menu select chart type
    And change the chart type among the same type but different chart
    Then the chart can change correctly
    And press undo
    Then it should undo correctly
    And press redo
    Then it should redo correctly
    And repeat previous steps but select different chart category
    Then the result should be correct

  Scenario: Creating and refreshing chart data in a text document
    When create a chart in the text document
    And from the main menu click 'Insert -> Object -> Chart'
    And select a chart type and click ok
    Then the chart should be created correctly
    And double click the chart and from the context menu select chart data
    Then the chart data dialog should pop up
    And modify the data, such as insert or delete a row, and click ok
    Then the chart should be refreshed correctly
    And press undo
    Then it should undo correctly
    And press redo
    Then it should redo correctly
    And double click the chart to enter edit mode
    And from the context menu select chart type
    And change the chart type among the same type but different chart
    Then the chart can change correctly
    And press undo
    Then it should undo correctly
    And press redo
    Then it should redo correctly
    And repeat previous steps but select different chart category
    Then the result should be correct
