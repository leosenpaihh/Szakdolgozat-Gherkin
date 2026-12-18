# Csoport: 56
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html

Feature: UI wording in context menu when right-clicking a chart

  Scenario Outline: Check context menu UI wording for <chartType> charts
    Given a new <chartType> has been created
    And a chart has been input
    And the selected chart is right-clicked in non-edit mode
    When the context menu UI wording is checked
    Then the UI wording should be correct

    Examples:
      | chartType |
      | SC        |
      | SW        |
