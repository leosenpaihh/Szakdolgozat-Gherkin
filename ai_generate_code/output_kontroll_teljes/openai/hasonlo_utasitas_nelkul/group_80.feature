# Csoport: 80
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1569_create_a_pie_chart_with_custom_settings.html

Feature: Create and Manage Pie Charts

  Background:
    Given a new SC document
    And input some data

  Scenario: Create a Pie chart with custom settings and save the document
    When I insert a Pie chart with custom settings
    Then the insertion should be successful
    When I check the settings and chart display
    Then all should be correct
    When I save the document and reload it
    Then the saved document should reload successfully with correct settings and display

  Scenario: Create a pie chart with custom settings and verify document
    When I insert a pie chart with custom settings
    Then the insertion should be successful
    When I check the settings and chart display
    Then all should be correct
    When I save the document and reload it
    Then the saved document should reload successfully with correct settings and display
