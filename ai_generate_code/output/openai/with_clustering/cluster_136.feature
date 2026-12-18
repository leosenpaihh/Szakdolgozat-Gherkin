# Cluster: 136
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Jumping TOC Test Cases

  Background:
    Given a new text document with two pages

  Scenario Outline: Verify jumping functionality in Table of Contents (TOC)
    When input two paragraphs in page <page_number_1> and then two paragraphs in page <page_number_2>
    And assign the first paragraph to Heading 1 style and the second to Heading 2 style for page <page_number_1> and page <page_number_2>
    And click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    And click OK button
    Then a default Index and Table is inserted correctly
    When move mouse on the <toc_item>
    And press Ctrl key and click any part of the <toc_item>
    Then it will jump to the <expected_paragraph>

  Examples:
    | page_number_1 | page_number_2 | toc_item | expected_paragraph      |
    | 1              | 2              | third    | first paragraph of page 2 |
    | 1              | 2              | fourth   | second paragraph of page 2  |

  Scenario: Verify no jumping happens on a regular click
    When input two paragraphs in page 1 and then two paragraphs in page 2
    And assign the first paragraph to Heading 1 style and the second to Heading 2 style for page 1 and page 2
    And click 'Insert-)Indexes and Tables-)Indexes and Tables...'
    And click OK button
    Then a default Index and Table is inserted correctly
    When move mouse on the fourth TOC item
    And click any part of the item
    Then there is no jumping happened