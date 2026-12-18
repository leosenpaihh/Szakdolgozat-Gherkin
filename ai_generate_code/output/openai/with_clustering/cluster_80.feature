# Cluster: 80
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Create a Pie Chart with Custom Settings

  Background:
    Given a new SC document
    When I input some data
    Then the document is created successfully

  Scenario Outline: Insert and verify Pie chart with custom settings
    When I insert a Pie chart with custom settings
    Then the insert is successful
    When I check the settings and chart display
    Then all settings and display are correct
    When I save the document and reload it
    Then the save and reload is successful and all settings and display are correct

  Examples:
    | Scenario Description                       |
    | AOOTest-809_Create_a_Pie_chart_with_custom_settings |
    | AOOTest-1569_create_a_pie_chart_with_custom_settings |