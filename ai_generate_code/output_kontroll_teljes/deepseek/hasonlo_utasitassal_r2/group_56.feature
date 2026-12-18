# Csoport: 56
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html

Feature: Context Menu UI Wording

  Scenario Outline: Verify context menu UI wording when right-clicking a chart
    Given a new <chartType> is created
    And a chart is entered
    When the selected chart is right-clicked in non-edit mode
    Then the context menu UI wording should be correct

    Examples:
      | chartType |
      | SC        |
      | SW        |
