# Csoport: 56
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html

Feature: UI wording of context menu on charts

  Scenario: Right-click a chart in SC
    Given a new SC document
    When I input a chart
    And I right-click the selected chart while not in edit mode
    Then the context menu UI wording should be displayed correctly

  Scenario: Right-click a chart in SW
    Given a new SW document
    When I input a chart
    And I right-click the selected chart while not in edit mode
    Then the context menu UI wording should be displayed correctly
