# Csoport: 56
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
# Teszt: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html

Feature: UI Wording Check for Chart Context Menu

  Background:
    Given a chart has been inputted

  Scenario Outline: Check UI wording for context menu on right click
    When I right click the selected chart in non-edit mode
    Then the UI wording should be:
      | Wording      |
      | <wording>    |

    Examples:
      | wording          |
      | Manual           |
      | Importance:      |

  Scenario: UI wording for New SC
    Given I start a new SC
    And I input a chart

  Scenario: UI wording for New SW
    Given I start a new SW
    And I input a chart
