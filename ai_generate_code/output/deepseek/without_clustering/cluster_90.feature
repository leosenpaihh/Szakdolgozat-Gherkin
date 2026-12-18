# Cluster: 90
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-300_Chart_Refresh_SC.html
Feature: Chart Refresh in Spreadsheet Document

  Scenario: Refresh chart when data source and data range are modified, and change chart type with undo/redo
    Given the application is launched and a spreadsheet document is created
    When the user inputs data in several columns and rows
    And the user selects sample data and creates a chart
    And the user modifies the data source
    Then the chart is refreshed correctly
    When the user modifies the data range
    Then the chart is refreshed correctly
    When the user double clicks the chart to enter edit mode
    And the user selects a chart type from the context menu
    And the user changes the chart type among the same type but a different chart
    Then the chart changes correctly
    When the user presses undo
    Then the undo is performed correctly
    When the user presses redo
    Then the redo is performed correctly
    When the user repeats steps 5 to 8 but selects a different chart category
    Then the result is correct

# Source: AOOTest-635_Chart_Refresh.html
Feature: Chart Refresh

  Scenario: Refresh chart data and change chart type with undo and redo
    Given Create a chart in Text Document, from main menu click 'Insert->Object->Chart'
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

