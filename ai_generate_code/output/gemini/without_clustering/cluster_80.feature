# Cluster: 80
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
Feature: Create a Pie chart with custom settings

  Scenario: Create a Pie chart with custom settings, check the settings and display, and save the document
    Given I create a new SC document and input some data
    Then the document is created successfully
    When I insert a Pie chart with custom settings
    Then the chart is inserted successfully
    And all chart settings and display are correct
    When I save the document and reload it
    Then the document is saved and reloaded successfully
    And all chart settings and display remain correct

# Source: AOOTest-1569_create_a_pie_chart_with_custom_settings.html
Feature: Create a pie chart with custom settings

  Scenario: Create, verify, and save a pie chart with custom settings
    Given a new SC document with input data
    Then the document should be created successfully
    When I insert a pie chart with custom settings
    Then the pie chart should be inserted successfully
    And the settings and chart display should be verified as correct
    When I save the document and reload it
    Then the document should be saved and reloaded successfully
    And the settings and chart display should remain correct

