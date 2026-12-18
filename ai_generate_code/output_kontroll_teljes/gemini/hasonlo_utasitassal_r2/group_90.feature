# Csoport: 90
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-300_Chart_Refresh_SC.html
# Teszt: AOOTest-635_Chart_Refresh.html

Feature: Chart Refresh Functionality

  Background:
    Given the application is launched
    And a document is created

  Scenario Outline: Verify chart modification and data refreshing
    Given a chart is created with sample data
    When I modify the <action>
    Then the chart is refreshed correctly
    And I press undo
    Then the action is undone correctly
    And I press redo
    Then the action is redone correctly
    And I enter chart edit mode
    And I change the chart type to <new_type>
    Then the chart type changes correctly
    And I press undo
    Then the chart type change is undone correctly
    And I press redo
    Then the chart type change is redone correctly

    Examples:
      | action         | new_type          |
      | data source    | different subtype |
      | data range     | different subtype |
      | chart category | different category|

  Scenario Outline: Verify text document chart operations
    Given I insert a chart via menu
    Then the chart is created correctly
    When I open the chart data dialog
    And I perform <data_action>
    Then the chart is refreshed correctly
    And I press undo
    Then the action is undone correctly
    And I press redo
    Then the action is redone correctly
    And I enter chart edit mode
    And I change the chart type to <new_type>
    Then the chart type changes correctly
    And I press undo
    Then the chart type change is undone correctly
    And I press redo
    Then the chart type change is redone correctly

    Examples:
      | data_action    | new_type          |
      | modify data    | different subtype |
      | insert row     | different subtype |
      | delete row     | different subtype |
      | chart category | different category|
