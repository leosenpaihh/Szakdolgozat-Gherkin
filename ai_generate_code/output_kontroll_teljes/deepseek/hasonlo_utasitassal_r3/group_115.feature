# Csoport: 115
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-308_KeyBoardChart_AsianTypography.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html

Feature: Chart keyboard accessibility

  Scenario: Accessing the Asian Typography page in chart title formatting
    Given a new spreadsheet document with data and a chart with a title
    And the chart is in edit mode with the title selected
    When the user opens the Format Title dialog from the context menu
    And navigates to the Asian Typography page
    And presses Tab or Alt+S
    Then the Apply spacing between Asian, Latin and Complex text cells checkbox can be selected
    And JAWS announces the new UI properly

  Scenario: Accessing the Include values from hidden cells option in data series formatting
    Given a new spreadsheet document with data and a chart
    And the chart is in edit mode with a data series selected
    When the user opens the Format Data Series dialog from the context menu
    And navigates to the Options tab
    And presses Alt+V
    Then the Include values from hidden cells checkbox is selected
    And pressing Tab allows the Include values from hidden cells checkbox to be selected
    And JAWS announces the new UI properly
