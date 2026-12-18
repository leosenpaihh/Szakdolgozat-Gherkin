# Cluster: 154
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
Feature: AOOTest-656 Default jumping TOC - Insert index and Table dialog - UI

  Scenario: Verify Preview checkbox behavior in Insert Index and Tables dialog
    Given a New Text Document is created
    When input two paragraphs
    And assign the first paragraph to Heading 1 style and the second Heading 2 style
    Then styles are assigned correctly
    When click 'Insert -> Index and Tables -> Indexes and Tables...' and check off the preview check box
    Then Insert Index/Table dialog pop up
    When check on the Preview check box
    Then it should be displayed
    When check the Level 2-10
    Then it should be the same as step 4

# Source: AOOTest-655_Default_jumping_TOC--default_Character_style.html
Feature: AOOTest-655 Default jumping TOC default Character style
  Scenario: Verify default Character style for LS and LE tokens in TOC Structure
    Given a new Text Document
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style and the second Heading 2 style
    Then the styles are assigned correctly
    When I click Insert->Indexes and Tables->Indexes and Tables
    Then Insert Index/Table dialog pops up
    When I check the LS and LE tokens in the Structure of TOC
    Then the Character Style's default value should be as expected
    When I check Level 2-10
    Then it should be the same as step 5

