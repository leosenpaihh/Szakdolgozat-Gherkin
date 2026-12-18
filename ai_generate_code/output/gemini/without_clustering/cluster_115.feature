# Cluster: 115
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-308_KeyBoardChart_AsianTypography.html
Feature: Keyboard navigation for Asian Typography in charts

  Scenario: Verify JAWS accessibility for Asian Typography settings
    Given a new document is created with data
    And a chart is created with a title
    When the user double clicks the chart to enter edit mode
    And the user selects the title
    And the user opens the context menu and selects format title
    And the user navigates to the Asian Typography page
    And the user presses Tab or Alt+s
    Then the checkbox for Apply spacing between Asian, Latin and Complex text cells should be selectable
    And JAWS should announce the UI element correctly

# Source: AOOTest-309_KeyBoardChart_Include_value_hidden.html
Feature: Keyboard navigation for chart options

  Scenario: Verify accessibility of Include values from hidden cells checkbox
    Given a new spreadsheet document is created with data
    And a chart is created using the data
    And the chart is in edit mode
    And a data series is selected
    When the user opens the Format data series context menu
    And the user navigates to the Options tab
    And the user presses Alt+V
    Then the Include values from hidden cells checkbox should be selected
    When the user presses Tab
    Then the Include values from hidden cells checkbox should remain accessible
    And JAWS should announce the new UI properly

