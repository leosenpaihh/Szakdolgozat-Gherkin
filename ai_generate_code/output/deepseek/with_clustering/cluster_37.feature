# Cluster: 37
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Table of Contents insertion and update

  Background:
    Given a new text document is open
    And two paragraphs are entered in the document

  Scenario Outline: Insert default TOC and update after modifying heading style
    Given the first paragraph is assigned the "<initial_style>" style
    And the second paragraph is assigned the "<second_initial_style>" style
    When the user clicks 'Insert->Index and Tables->Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    When the user clicks the OK button
    Then a default Index and Table should be inserted correctly
    When the second paragraph style is changed to "<updated_style>"
    And the user right-clicks on the TOC and selects the Update menu item
    Then the TOC should update correctly
    And the TOC item should reflect the change from "<second_initial_style>" to "<updated_style>"

    Examples:
      | initial_style | second_initial_style | updated_style |
      | Heading 1     | Heading 2            | Heading 3     |

  Scenario: Insert TOC with default settings
    Given the first paragraph is assigned the "Heading 1" style
    And the second paragraph is assigned the "Heading 2" style
    When the user clicks 'Insert->Index and Tables->Indexes and Tables...'
    Then the Insert Index/Table dialog should pop up
    When the user clicks the OK button
    Then a default Index and Table should be inserted correctly