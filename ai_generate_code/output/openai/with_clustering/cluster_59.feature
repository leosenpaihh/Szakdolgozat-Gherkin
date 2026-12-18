# Cluster: 59
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 59
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-806_Edit_paragraph_styles.html
Feature: Edit Paragraph Styles

  Background:
    Given Launch OO and new a text document

  Scenario: Change paragraph styles
    When I input 1 paragraph
    And I change style of the paragraph to 'Bullet 1' by 'Style List-)Paragraph' dialog
    Then the paragraph displays with 'Bullet 1' style
    And I repeat step 3 for several times with other values (Bullet2, Default Text, First Line Indent, Heading 1, Heading 2, Numbering List 1, Text Body Indent, Text Body Single, Title ...)
    Then the style of the paragraph changes correctly each time
    And I undo then redo for several times
    Then operations are undone then redone correctly

