# Csoport: 80
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1569_create_a_pie_chart_with_custom_settings.html

Feature: Create a Pie chart with custom settings

  Scenario: AOOTest-809 Create a Pie chart with custom settings, check the settings and display, and save the document
    Given a new SC document is created and some data is input
    Then the document is created successfully
    When a Pie chart with custom settings is inserted
    Then the chart is inserted successfully
    When the settings and chart display are checked
    Then all settings and display are correct
    When the document is saved and reloaded, and the settings and chart display are checked again
    Then the document is saved and reloaded successfully, and all settings and display are correct

  Scenario: AOOTest-1569 Create a pie chart with custom settings, check the settings and display and save the document
    Given a new SC document is created and some data is input
    Then the document is created successfully
    When a pie chart with custom settings is inserted
    Then the chart is inserted successfully
    When the settings and chart display are checked
    Then all settings and display are correct
    When the document is saved and reloaded, and the settings and chart display are checked again
    Then the document is saved and reloaded successfully, and all settings and display are correct
