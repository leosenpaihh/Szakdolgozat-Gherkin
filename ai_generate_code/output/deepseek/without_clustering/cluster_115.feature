# Cluster: 115
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-308_KeyBoardChart_AsianTypography.html
Feature: Keyboard navigation and accessibility in Asian Typography page of Format Title dialog

Scenario: Verify applying spacing between Asian, Latin and Complex text cells via keyboard
  Given a new sc document is created with some data
  And a chart is created using the data with a title inserted
  When the chart is double-clicked to enter edit mode
  And the title is selected and Format Title is chosen from the context menu
  And the Asian Typography page is opened
  When Tab or Alt+s is pressed
  Then the checkbox Apply spacing between Asian, Latin and Complex text cells could be selected
  And JAWS can announce the new UI properly

# Source: AOOTest-309_KeyBoardChart_Include_value_hidden.html
Feature: AOOTest-309 KeyBoardChart Include value hidden

Scenario: Keyboard navigation and screen reader announcement for Include values from hidden cells option
  Given a new sc document is created and some data is entered
  And a chart is created using the data
  When the chart is double clicked to enter edit mode
  And a data series is selected and right clicked to open the context menu
  And Format data series is selected from the context menu
  And the Options tab is opened
  When alt+V is pressed
  Then the Include values from hidden cells check box is selected
  When tab is pressed
  Then the Include values from hidden cells check box can be selected
  And JAWS announces the new UI properly

