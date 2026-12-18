# Cluster: 115
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Keyboard accessibility for chart formatting options

  Background:
    Given a new spreadsheet document is open with sample data
    And a chart is created from the sample data
    And the chart is in edit mode

  Scenario: Verify Asian Typography settings for chart title via keyboard
    When I select the chart title
    And I open the context menu and select format title
    And I navigate to the Asian Typography page
    And I press "Tab" or "Alt+s"
    Then the "Apply spacing between Asian, Latin and Complex text" checkbox should be selectable
    And JAWS should announce the UI element correctly

  Scenario: Verify Include values from hidden cells setting via keyboard
    When I select a data series
    And I open the context menu and select Format data series
    And I navigate to the Options tab
    And I press "Alt+v"
    Then the "Include values from hidden cells" checkbox should be selected
    And I press "Tab"
    And the "Include values from hidden cells" checkbox should be selectable
    And JAWS should announce the UI element correctly