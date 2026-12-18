# Csoport: 90
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Chart Refresh

  Scenario Outline: Refresh chart after modifying data source and chart type in a spreadsheet document
    Given the application is launched and a spreadsheet document is created
    And data is entered in several columns and rows
    And sample data is selected and a chart is created
    When the data source is modified
    Then the chart is refreshed correctly
    When the data range is modified
    Then the chart is refreshed correctly
    When the chart is double-clicked to enter edit mode
    And the chart type is selected from the context menu
    And the chart type is changed to <chartType> within the same category
    Then the chart changes correctly
    When undo is pressed
    Then the undo is performed correctly
    When redo is pressed
    Then the redo is performed correctly
    When the steps are repeated with a different chart category <chartCategory>
    Then the result is correct

    Examples:
      | chartType | chartCategory |
      | different chart of same type | same category |
      | different chart of same type | different category |

  Scenario Outline: Refresh chart after modifying data in a text document
    Given a chart is created in a text document from the main menu Insert-Object-Chart
    And a chart type is selected and confirmed
    Then the chart is created correctly
    When the chart is double-clicked and chart data is selected from the context menu
    Then the chart data dialog pops up
    When the data is modified by <dataAction> and confirmed
    Then the chart is refreshed correctly
    When undo is pressed
    Then the undo is performed correctly
    When redo is pressed
    Then the redo is performed correctly
    When the chart is double-clicked to enter edit mode
    And the chart type is selected from the context menu
    And the chart type is changed to <chartType> within the same category
    Then the chart changes correctly
    When undo is pressed
    Then the undo is performed correctly
    When redo is pressed
    Then the redo is performed correctly
    When the steps are repeated with a different chart category <chartCategory>
    Then the result is correct

    Examples:
      | dataAction | chartType | chartCategory |
      | inserting a row | different chart of same type | same category |
      | deleting a row | different chart of same type | different category |
