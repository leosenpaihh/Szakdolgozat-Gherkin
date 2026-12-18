# Csoport: 80
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1569_create_a_pie_chart_with_custom_settings.html

Feature: Create a Pie chart with custom settings

  Scenario: Create a Pie chart with custom settings and save document
    Given I create a new SC document and input some data
    When I insert a Pie chart with custom settings
    Then the Pie chart should be inserted successfully
    And the settings and chart display should be correct
    When I save the document and reload it
    Then the document should be saved and reloaded successfully
    And the settings and chart display should remain correct

  Scenario: Create a pie chart with custom settings and save document (alternate)
    Given I create a new SC document and input some data
    When I insert a pie chart with custom settings
    Then the pie chart should be inserted successfully
    And the settings and chart display should be correct
    When I save the document and reload it
    Then the document should be saved and reloaded successfully
    And all settings and display should be correct
