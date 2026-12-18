# Cluster: 165
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 165
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-662_TOC_-_Create_from_-_Additional_Styles.html
Feature: Create Additional Styles in TOC

  Background:
    Given a user has created a text document with three paragraph styles named A, B, and C

  Scenario: Adding Additional Styles to the Table of Contents
    When the user selects the menu Insert -> Indexes and Tables -> Indexes and Tables -> Index/Table tab
    Then the Indexes and Tables dialog pops up
    And the user checks the Additional Styles option
    Then the Additional Style button is enabled
    When the user clicks the Additional Style button
    Then the Assign Styles dialog pops up
    When the user assigns styles A, B, and C to Level 1, 2, and 3 separately using the Left/Right button and clicks OK
    Then the Assign Styles dialog is closed
    And the user clicks OK in the Indexes and Tables dialog
    Then the Indexes and Tables dialog is closed
    When the user reopens the Indexes and Tables dialog and unchecks the Additional Styles option and clicks OK
    Then paragraph 1, 2, and 3 are not in the TOC

