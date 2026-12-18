# Cluster: 56
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-306_UI_wording_Context_Menu_SC_Right_click_a_chart.html
Feature: UI wording of the context menu for charts

Scenario: Verify the context menu wording when right-clicking a chart
Given a new SC has been created
And a chart is added to the SC
When I right-click the selected chart in non-edit mode
Then the context menu should display the correct UI wording

# Source: AOOTest-798_UI_wording_Context_Menu_SW_Right_click_a_chart.html
Feature: Verify UI wording in the Context Menu for a chart

  Scenario: Verify context menu options when right-clicking a chart
    Given a new SW is created
    And a chart is added to the SW
    When I right-click the selected chart in non-edit mode
    Then the UI wording should display the correct context menu options

