# Cluster: 112
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 112
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-679_Change_numbering_type_contain_outline_style_number.html
Feature: Change numbering type containing outline style number

  Scenario: Change numbering type for a selection across existing numbered paragraphs
    Given a new writer document with 10 paragraphs
    And paragraphs 1 to 5 have a numbering style applied
    And paragraphs 6 to 10 have a different numbering style applied
    When I select paragraphs 5 to 7
    And I open the Bullets and Numbering dialog from the context menu
    And I switch to the Numbering Type tab
    And I select a new numbering type different from the ones applied in the initial state
    And I click the OK button
    Then paragraphs 1 to 4 should have the first numbering style applied
    And paragraphs 8 to 10 should have the second numbering style applied
    And paragraphs 5 to 7 should have the new numbering type applied

