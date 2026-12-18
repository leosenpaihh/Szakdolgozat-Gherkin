# Cluster: 165
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 165
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-662_TOC_-_Create_from_-_Additional_Styles.html
Feature: Create table of contents from additional styles

Scenario: Create TOC with additional styles assigned to levels
  Given a new Text Document is open
  And 3 paragraph styles are created from the Style list panel named A, B, C
  When the user selects menu Insert-Indexes and Tables-Indexes and Tables-Index/Table tab
  Then the Indexes and Tables dialog pops up
  When the user checks on Additional Styles
  Then the Additional Style button is enabled
  When the user clicks the Additional Style button
  Then the Assign Styles dialog pops up
  When the user assigns A, B, C to Level 1, 2, 3 separately by Left/Right button and clicks OK
  Then the Assign Styles dialog is closed
  When the user clicks OK
  Then the Indexes and Tables dialog is closed
  When the user reopens the Indexes and Tables dialog checks off Additional Styles and clicks OK
  Then the paragraph 1, 2, 3 are not in TOC
  And Manual
  And Importance:

