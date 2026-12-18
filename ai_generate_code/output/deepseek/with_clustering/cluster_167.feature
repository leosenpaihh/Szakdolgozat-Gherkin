# Cluster: 167
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 167
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-677_Apply_numbering_type_to_paragraphs_has_Heading_style.html
Feature: Apply numbering type to paragraphs with Heading style

  Scenario: Apply numbering type to paragraphs and verify undo redo
    Given Create a new writer document and input several paragraphs
    Then Paragraphs successfully created
    When Select several paragraphs in the new created paragraphs and apply numbering from tool bar
    Then Default numbering are correctly applied to the specified paragraphs
    When Select these paragraphs then open 'Bullest and Numbering" dialog from right click  -> Numbering/Bullets and then switch to Numbering Type tab
    And Select another numbering type
    And Click ok
    Then All the selected Paragraphs applied with number using the selected numbering type
    When Undo/Redo several times
    Then The previous action can be successfully undo/redo

