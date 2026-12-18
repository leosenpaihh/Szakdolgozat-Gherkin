# Csoport: 80
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1569_create_a_pie_chart_with_custom_settings.html

Feature: Create a Pie chart with custom settings

  Scenario Outline: Create a Pie chart with custom settings, check settings and display, and save the document
    Given a new SC document is created and data is input
    When a Pie chart with custom settings is inserted
    Then the settings and chart display are checked and all are correct
    When the document is saved and reloaded
    Then the document saves and reloads successfully and all settings and display are correct
    Examples:
      | testCase |
      | AOOTest-809 |
      | AOOTest-1569 |
