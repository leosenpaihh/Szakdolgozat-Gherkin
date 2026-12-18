# Csoport: 56
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html

Feature: UI Wording Context Menu

  Background:
    Given the user has input a chart
    And the chart is not in edit mode

  Scenario: Right click a chart to check UI wording for SC
    When the user right clicks the selected chart
    Then the UI wording should be "Manual"
    And the importance should be displayed

  Scenario: Right click a chart to check UI wording for SW
    When the user right clicks the selected chart
    Then the UI wording should be "Manual"
    And the importance should be displayed
