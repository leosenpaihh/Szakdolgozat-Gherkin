# Csoport: 90
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Chart Refresh

  Scenario: AOOTest-300_Chart_Refresh_SC
    Given Launch application and create a SC document.
    When Input some data in several columns and rows
    And Select sample data and create a chart
    And Modify the data source
    Then Chart refreshed correctly
    When Modify the data range
    Then Chart refreshed correctly
    When Double click chart, enter edit mode
    And From context select chart type
    And Change chart type(among same type, but different chart)
    Then Chart can change correctly
    When Press undo
    Then Undo correctly
    When Press redo
    Then Redo correctly
    When Repeat step 5-8, but select different chart category
    Then result is correct.

  Scenario: AOOTest-635_Chart_Refresh
    Given Create a chart in Text Document, from main menu click 'Insert-)Object-)Chart'
    When Select a chart type and click ok
    Then Chart created correctly
    When Double click the chart, and from context menu select chart data
    Then Chart data dialog pop up
    When Modify the data, such as insert or delete or row, click Ok
    Then Chart refreshed correctly
    When Press undo
    Then Undo correctly
    When Press redo
    Then Redo correctly
    When Double click chart, enter edit mode
    And From context select chart type
    And Change chart type(among same type, but different chart)
    Then Chart can change correctly
    When Press undo
    Then Undo correctly
    When Press redo
    Then Redo correctly
    When Repeat step 5-8, but select different chart category
    Then result is correct.
