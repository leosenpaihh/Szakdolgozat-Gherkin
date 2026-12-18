# Cluster: 56
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
Feature: UI Wording in Context Menu

  Background:
    Given a chart is selected and not in edit mode

  Scenario: Check UI wording in context menu
    When I right click the selected chart
    Then the UI wording should be "Manual"
    And the importance should be "Importance:"

# Source: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html
Feature: Context Menu UI Wording

  Background:
    Given I have input a chart

  Scenario: Check UI wording on right click of a chart
    When I right click the selected chart
    Then the UI wording should be "Manual"
    And the importance should be displayed as "Importance:"

