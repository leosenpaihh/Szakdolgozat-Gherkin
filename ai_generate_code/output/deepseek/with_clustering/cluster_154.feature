# Cluster: 154
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Default jumping TOC in Insert Index and Tables dialog

  Background:
    Given a new text document is open
    And two paragraphs are input
    And the first paragraph is assigned Heading 1 style
    And the second paragraph is assigned Heading 2 style

  Scenario: Preview checkbox behavior in Insert Index and Tables dialog
    When the user clicks Insert > Indexes and Tables > Indexes and Tables...
    Then the Insert Index/Table dialog pops up
    When the user unchecks the Preview checkbox
    Then the Preview checkbox is unchecked
    When the user checks the Preview checkbox
    Then the Preview checkbox is checked
    And the Level 2-10 settings remain the same as before

  Scenario: Default character style for LS and LE tokens in TOC Structure
    When the user clicks Insert > Indexes and Tables > Indexes and Tables...
    Then the Insert Index/Table dialog pops up
    And the LS and LE tokens in the Structure of TOC have the default character style
    And the Level 2-10 settings remain the same as Level 1