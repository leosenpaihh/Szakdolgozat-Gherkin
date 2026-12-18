# Csoport: 115
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-308_KeyBoardChart_AsianTypography.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html

Feature: Chart Formatting Accessibility

  Scenario: AOOTest-308 Keyboard access to Apply spacing between Asian, Latin and Complex text cells on Asian Typography page
    Given a new spreadsheet document with some data
    And a chart with a title is created from the data
    When the chart is double-clicked to enter edit mode
    And the title is selected and Format Title is chosen from the context menu
    And the Asian Typography page is opened
    And tab or Alt+s is pressed
    Then the Apply spacing between Asian, Latin and Complex text cells checkbox can be selected
    And JAWS can announce the new UI properly

  Scenario: AOOTest-309 Keyboard access to Include values from hidden cells on Format Data Series Options tab
    Given a new spreadsheet document with some data
    And a chart is created from the data
    When the chart is double-clicked to enter edit mode
    And a data series is selected and Format Data Series is chosen from the context menu
    And the Options tab is opened
    And alt+V is pressed
    Then the Include values from hidden cells checkbox is selected
    When tab is pressed
    Then the Include values from hidden cells checkbox can be selected
    And JAWS can announce the new UI properly
