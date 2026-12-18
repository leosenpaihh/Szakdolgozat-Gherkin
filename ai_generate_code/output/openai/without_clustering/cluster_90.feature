# Cluster: 90
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-300_Chart_Refresh_SC.html
Feature: Chart Refresh Functionality

  Background:
    Given the user has launched the application
    And the user has created a SC document

  Scenario: Creating and modifying a chart
    When the user inputs some data in several columns and rows
    And the user selects sample data and creates a chart
    And the user modifies the data source
    Then the chart is refreshed correctly
    And the user modifies the data range
    Then the chart is refreshed correctly
    And the user double clicks the chart to enter edit mode
    And the user selects chart type from context
    And the user changes the chart type
    Then the chart can change correctly
    When the user presses undo
    Then the undo is correct
    When the user presses redo
    Then the redo is correct
    When the user repeats the steps for modifying the data source and chart type, but selects a different chart category
    Then the result is correct

# Source: AOOTest-635_Chart_Refresh.html
Feature: Chart Refresh Functionality

  Background:
    Given a Text Document is open

  Scenario: Create and refresh a chart
    When the user creates a chart from the main menu by selecting 'Insert -> Object -> Chart'
    Then the chart should be created correctly

    When the user selects a chart type and clicks OK
    Then the chart should be created correctly

    When the user double clicks the chart and selects chart data from the context menu
    Then the chart data dialog should pop up

    When the user modifies the data by inserting or deleting a row and clicks OK
    Then the chart should be refreshed correctly

    When the user presses undo
    Then the undo action should work correctly

    When the user presses redo
    Then the redo action should work correctly

    When the user double clicks the chart to enter edit mode
    Then the user should be in edit mode

    When the user selects a chart type from the context menu
    Then the selected chart type should be displayed

    When the user changes the chart type to a different chart of the same category
    Then the chart should change correctly

    When the user presses undo
    Then the undo action should work correctly

    When the user presses redo
    Then the redo action should work correctly

    When the user repeats steps 5 to 8 but selects a different chart category
    Then the result should be correct

