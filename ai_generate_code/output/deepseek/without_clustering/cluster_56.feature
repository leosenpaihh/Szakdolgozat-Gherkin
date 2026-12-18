# Cluster: 56
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
Feature: Context menu wording when right-clicking a chart

Scenario: Right-click a selected chart in non-edit mode to check UI wording
  Given a new SC is created
  When the user inputs a chart
  And right-clicks the selected chart in non-edit mode
  Then the context menu UI wording should be checked

# Source: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html
Feature: Context Menu UI Wording for SW Right Click on a Chart

  Scenario: Right click a chart in view mode and verify context menu UI wording
    Given a new SW is created
    And a chart is input and not in edit mode
    When the user right clicks the selected chart
    Then the context menu UI wording should display the expected labels including Manual and Importance

