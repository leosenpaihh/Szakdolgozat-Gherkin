# Csoport: 115
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-308_KeyBoardChart_AsianTypography.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html

Feature: Chart Formatting Accessibility

  Scenario: AOOTest-308 Keyboard navigation on Asian Typography page
    Given a new spreadsheet document with some data is created
    And a chart is created using the data and a title is inserted
    When the chart is double-clicked to enter edit mode
    And the title is selected and Format Title is chosen from the context menu
    And the Asian Typography page is opened
    And tab is pressed or Alt+s is pressed
    Then the Apply spacing between Asian, Latin and Complex text cells checkbox can be selected
    And JAWS announces the new UI properly

  Scenario: AOOTest-309 Keyboard navigation on Include values from hidden cells option
    Given a new spreadsheet document with some data is created
    And a chart is created using the data
    When the chart is double-clicked to enter edit mode
    And a data series is selected and Format Data Series is chosen from the context menu
    And the Options tab is opened and Alt+V is pressed
    Then the Include values from hidden cells checkbox is selected
    When tab is pressed
    Then the Include values from hidden cells checkbox can be selected
    And JAWS announces the new UI properly
