# Csoport: 80
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1569_create_a_pie_chart_with_custom_settings.html

Feature: Create and verify pie charts with custom settings

  Scenario Outline: Create, verify, and persist a pie chart with custom settings
    Given I have a new spreadsheet document with data
    When I insert a pie chart with custom settings
    Then the chart settings and display should be correct
    And I save and reload the document
    Then the chart settings and display should remain correct after reloading

    Examples:
      | test_case_id |
      | AOOTest-809  |
      | AOOTest-1569 |
