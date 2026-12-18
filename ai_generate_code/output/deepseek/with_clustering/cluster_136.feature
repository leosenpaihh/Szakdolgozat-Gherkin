# Cluster: 136
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Default jumping TOC

  Background:
    Given a new text document with two pages
    And two paragraphs are input on page 1
    And two paragraphs are input on page 2
    And the first paragraph on each page is assigned Heading 1 style
    And the second paragraph on each page is assigned Heading 2 style
    And an index and table is inserted via Insert > Indexes and Tables > Indexes and Tables...
    And the document is saved

  Scenario: Ctrl+click jumps to the first paragraph of page 2 from the third TOC item
    When the mouse is moved over the third TOC item
    And the Ctrl key is pressed and any part of the third item is clicked
    Then the cursor jumps to the first paragraph of page 2

  Scenario: Clicking the fourth TOC item without Ctrl does not jump
    When the mouse is moved over the fourth TOC item
    And any part of the fourth item is clicked
    Then no jumping occurs

  Scenario: Ctrl+click jumps to the second paragraph of page 2 from the fourth TOC item
    When the mouse is moved over the fourth TOC item
    And the Ctrl key is pressed and any part of the fourth item is clicked
    Then the cursor jumps to the second paragraph of page 2