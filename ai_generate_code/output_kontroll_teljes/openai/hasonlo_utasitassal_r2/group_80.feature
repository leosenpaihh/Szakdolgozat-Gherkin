# Csoport: 80
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-809_Create_a_Pie_chart_with_custom_settings.html
# Teszt: AOOTest-1569_create_a_pie_chart_with_custom_settings.html

Feature: Create and Save a Pie Chart with Custom Settings

  Background:
    Given a new SC document is created with input data

  Scenario Outline: Create and verify a Pie chart with custom settings
    When <action>
    Then <result>

  Examples:
    | action                                                  | result                                                |
    | Insert a Pie chart with custom settings                | Insert successfully                                   |
    | Check the settings and chart display                   | All correct                                          |
    | Save the document and reload it, check the settings    | Save and reload document successfully, all settings and display correct |
