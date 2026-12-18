# Cluster: 154
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-656_Default_jumping_TOC--Insert_index_and_Table_dialog_-_UI.html
Feature: Insert Index and Table Dialog UI

  Background:
    Given I have a document open

  Scenario: Insert Index and Table dialog appears with correct settings
    When I input two paragraphs
    And I assign the first paragraph to Heading 1 style
    And I assign the second paragraph to Heading 2 style
    Then it should assign correctly
    When I click 'Insert' and select 'Index and Tables'
    And I check the preview check box
    Then the Insert Index/Table dialog should pop up
    And it should display the preview check box
    When I check the Level 2-10
    Then it should be the same as the previous step

# Source: AOOTest-655_Default_jumping_TOC--default_Character_style.html
Feature: Test Table of Contents (TOC) Structure

  Background:
    Given a document with two paragraphs
    And the first paragraph is assigned to Heading 1 style
    And the second paragraph is assigned to Heading 2 style

  Scenario: Verify default character style in TOC
    When the user clicks "Insert->Indexes and Tables->Indexes and Tables..."
    Then the Insert Index/Table dialog should pop up
    And the user checks the 'LS' and 'LE' tokens in the Structure of TOC
    Then the character style's default value should be validated
    And the user checks Level 2-10
    Then it should be the same as the previous step

