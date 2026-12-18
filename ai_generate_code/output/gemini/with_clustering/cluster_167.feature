# Cluster: 167
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 167
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-677_Apply_numbering_type_to_paragraphs_has_Heading_style.html
Feature: Apply numbering type to paragraphs having Heading style

  Scenario: Apply numbering type to paragraphs with Heading style
    Given a new writer document is created
    And several paragraphs are input into the document
    When I select several paragraphs and apply numbering from the toolbar
    Then default numbering should be correctly applied to the specified paragraphs
    When I select these paragraphs
    And I open the Bullets and Numbering dialog from the right-click menu
    And I switch to the Numbering Type tab
    And I select another numbering type and click ok
    Then all selected paragraphs should be applied with the selected numbering type
    When I perform undo/redo several times
    Then the previous actions should be successfully undone or redone

