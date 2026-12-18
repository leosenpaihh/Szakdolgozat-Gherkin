# Cluster: 154
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
Feature: Default jumping TOC - Insert index and Table dialog UI

  Scenario: Verify the Index/Table dialog preview behavior
    Given a new text document
    And input two paragraphs
    And assign the first paragraph to "Heading 1" style
    And assign the second paragraph to "Heading 2" style
    When I open the "Insert" menu
    And select "Indexes and Tables"
    And select "Indexes and Tables..."
    And check the "Preview" check box
    Then the "Insert Index/Table" dialog should pop up
    And the preview should be visible
    When I check the "Level 2-10"
    Then the preview should update accordingly

# Source: AOOTest-655_Default_jumping_TOC--default_Character_style.html
Feature: Default Character Style in TOC Structure

  Scenario: Verify default LS and LE character styles in TOC Structure
    Given a new text document
    And the user inputs two paragraphs
    When the user assigns the first paragraph to Heading 1 style
    And the user assigns the second paragraph to Heading 2 style
    And the user opens the Insert Indexes and Tables dialog
    Then the LS and LE tokens in the Structure of the TOC should have the correct default character styles
    And Level 2 through 10 should reflect the same character style settings as Level 1

