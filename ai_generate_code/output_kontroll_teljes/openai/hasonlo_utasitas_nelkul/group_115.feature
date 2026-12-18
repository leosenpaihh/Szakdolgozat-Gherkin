# Csoport: 115
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-308_KeyBoardChart_AsianTypography.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html

Feature: Keyboard Chart Functionality

  Background:
    Given a new spreadsheet document is created

  Scenario: Asian Typography
    When using the data to create a chart and insert a title
    And double click the chart to enter edit mode
    And select the title and from context menu select format title
    And go to Asian Typography page
    And press tab or press Alt+s
    Then check box Apply spacing between Asian, Latin and Complex text cells could be selected
    And listen to JAWS
    Then JAWS can announce the new UI properly

  Scenario: Include Values from Hidden Cells
    When using the data to create a chart
    And double click the chart to enter edit mode
    And select a data series and right click mouse, from context menu select Format data series
    And go to Options tab, press alt+V
    Then check box Include values from hidden cells is selected
    And press tab
    Then check box Include values from hidden cells could be selected
    And listen to JAWS
    Then JAWS can announce the new UI properly
