# Cluster: 167
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 167
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-677_Apply_numbering_type_to_paragraphs_has_Heading_style.html
Feature: Apply numbering type to paragraphs with Heading style

  Background:
    Given a new writer document is created
    And several paragraphs are inputted

  Scenario: Apply default numbering to selected paragraphs
    When several paragraphs are selected
    And numbering is applied from the toolbar
    Then default numbering is correctly applied to the specified paragraphs

  Scenario: Change numbering type for selected paragraphs
    Given several paragraphs are selected
    When the "Bullets and Numbering" dialog is opened from right click
    And the Numbering Type tab is selected
    And a different numbering type is chosen and confirmed
    Then all the selected paragraphs are applied with the number using the selected numbering type

  Scenario: Undo and redo actions
    When actions are undone several times
    And actions are redone several times
    Then the previous actions can be successfully undone and redone

