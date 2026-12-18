# Csoport: 56
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html

Feature: Context Menu UI Wording

Scenario: Right click a chart in SC
  Given a new SC is created
  And a chart is input
  When the selected chart is right clicked in non-edit mode
  Then the UI wording should be checked

Scenario: Right click a chart in SW
  Given a new SW is created
  And a chart is input
  When the selected chart is right clicked in non-edit mode
  Then the UI wording should be checked
