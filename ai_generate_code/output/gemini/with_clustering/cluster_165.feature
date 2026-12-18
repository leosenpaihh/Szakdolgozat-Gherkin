# Cluster: 165
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 165
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-662_TOC_-_Create_from_-_Additional_Styles.html
Feature: Create Table of Contents using Additional Styles

  Scenario: Create a Table of Contents with Additional Styles
    Given a new text document is created
    And three paragraph styles named A, B, and C are created from the Style list panel
    When the user selects Insert, Indexes and Tables, Indexes and Tables
    Then the Indexes and Tables dialog pops up
    And the user checks the Additional Styles option
    And the Additional Style button is enabled
    When the user clicks the Additional Style button
    Then the Assign Styles dialog pops up
    When the user assigns style A to Level 1, style B to Level 2, and style C to Level 3 using the Left/Right buttons
    And the user clicks OK
    Then the Assign Styles dialog is closed
    When the user clicks OK in the Indexes and Tables dialog
    Then the Indexes and Tables dialog is closed
    When the user reopens the Indexes and Tables dialog
    And the user unchecks the Additional Styles option
    And the user clicks OK
    Then the paragraphs formatted with styles A, B, and C are not included in the Table of Contents

