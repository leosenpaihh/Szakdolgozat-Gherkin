# Csoport: 115
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-308_KeyBoardChart_AsianTypography.html
# Teszt: AOOTest-309_KeyBoardChart_Include_value_hidden.html

Feature: Keyboard Accessibility for Chart Formatting Options

Background:
  Given a new spreadsheet document is created with data
  And a chart is created from the data

Scenario: Verify Asian Typography settings via keyboard
  Given the chart is in edit mode
  When the title is selected
  And the format title dialog is opened
  And the Asian Typography page is selected
  And the user navigates using tab or Alt+s
  Then the checkbox Apply spacing between Asian, Latin and Complex text cells should be selectable
  And JAWS should announce the UI element properly

Scenario: Verify Include values from hidden cells setting via keyboard
  Given the chart is in edit mode
  When a data series is selected
  And the Format data series dialog is opened
  And the Options tab is selected
  And the user presses Alt+V
  Then the checkbox Include values from hidden cells should be selected
  When the user presses tab
  Then the checkbox Include values from hidden cells should be selectable
  And JAWS should announce the UI element properly
