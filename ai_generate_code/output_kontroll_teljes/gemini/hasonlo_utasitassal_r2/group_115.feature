# Csoport: 115
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-308_KeyBoardChart_AsianTypography.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html

Feature: Chart Formatting Accessibility

  Background:
    Given a new spreadsheet document is created
    And some data is populated

  Scenario: Verify Asian Typography settings accessibility in chart title
    Given a chart is created from the data
    And a chart title is inserted
    When the user enters chart edit mode
    And the user selects the title and opens the format title context menu
    And the user navigates to the Asian Typography page
    And the user presses Tab or Alt+s
    Then the Apply spacing between Asian, Latin and Complex text checkbox should be selectable
    And JAWS should announce the UI element properly

  Scenario: Verify Include values from hidden cells accessibility
    Given a chart is created from the data
    When the user enters chart edit mode
    And the user selects a data series and opens the Format data series context menu
    And the user navigates to the Options tab
    And the user presses Alt+v
    Then the Include values from hidden cells checkbox should be selected
    When the user presses Tab
    Then the Include values from hidden cells checkbox should be selectable
    And JAWS should announce the UI element properly
