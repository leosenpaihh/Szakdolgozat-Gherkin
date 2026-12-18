# Csoport: 80
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1569_create_a_pie_chart_with_custom_settings.html

Feature: Create a Pie Chart with Custom Settings

  Background: 
    Given a new SC document
    And I input some data

  Scenario Outline: Create and save a Pie chart with custom settings
    When I insert a Pie chart with custom settings
    Then the insert should be successful
    And I check the settings and chart display
    Then all settings and display should be correct
    When I save the document and reload it
    Then the save and reload should be successful
    And all settings and display should be correct

  Examples: 
    | test_case                    |
    | AOOTest-809                 |
    | AOOTest-1569                |
