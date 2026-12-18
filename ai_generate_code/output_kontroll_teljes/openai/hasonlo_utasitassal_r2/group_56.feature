# Csoport: 56
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html

Feature: Context Menu UI Wording for Charts

  Background:
    Given a chart is inputted and selected
  
  Scenario Outline: Check UI wording for context menu after right-clicking a chart
    When the user right-clicks the selected chart not in edit mode
    Then check the UI wording
      | Expected Wording   |
      | Manual             |
      | Importance:       |

  Examples:
    | Expected Wording   |
    | Manual             |
    | Importance:       |
