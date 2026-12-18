# Csoport: 80
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1569_create_a_pie_chart_with_custom_settings.html

Feature: Create and save Pie charts with custom settings

  Scenario Outline: Create a Pie chart with custom settings and verify persistence
    Given a new spreadsheet document with data
    When I insert a Pie chart with custom settings
    Then the chart settings and display should be correct
    And I save and reload the document
    Then the chart settings and display should remain correct

    Examples:
      | Test Case ID |
      | AOOTest-809  |
      | AOOTest-1569 |
