# Cluster: 80
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
Feature: Create a Pie chart with custom settings

  Background:
    Given New a SC document
    When input some data
    Then Document create successfully

  Scenario: Insert and verify a Pie chart with custom settings
    When Insert a Pie chart with custom settings
    Then Insert successfully
    And Check the settings and chart display
    Then All correct
    When Save the document
    And reload the document
    And check the settings and chart display again
    Then Save and reload document successfully, all settings and display correct

# Source: AOOTest-1569_create_a_pie_chart_with_custom_settings.html
Feature: Create a pie chart with custom settings

  Background:
    Given new a SC document
    And input some data

  Scenario: Create and verify a pie chart
    When I insert a pie chart with custom settings
    Then the insert should be successful
    When I check the settings and chart display
    Then all should be correct
    When I save the document and reload it
    Then the save and reload document should be successful
    And all settings and display should be correct

