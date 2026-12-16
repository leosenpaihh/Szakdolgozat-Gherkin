# Cluster: 37
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Table of Contents Management

  Background:
    Given a New Text Document
  
  Scenario Outline: Modify the Table of Contents
    When I input "<paragraphs>"
    And I assign the first paragraph to "<heading1>" style and the second to "<heading2>" style
    And I click "Insert-)Index and Tables-)Indexes and Tables..."
    Then the Insert Index/Table dialog should pop up
    And I click the OK button
    Then a default Index and Table should be inserted correctly
    And I change the second paragraph's style to "<heading3>"
    And I right click on the TOC and select Update
    Then the TOC should update correctly, reflecting the Heading 2 change to Heading 3 in TOC item

  Examples:
    | paragraphs            | heading1   | heading2   | heading3   |
    | Input two paragraphs. | Heading 1  | Heading 2  | Heading 3  |

  Scenario Outline: Insert Table of Contents with Default Settings
    When I input "<paragraphs>"
    And I assign the first paragraph to "<heading1>" style and the second to "<heading2>" style
    And I click "Insert-)Index and Tables-)Indexes and Tables..."
    Then the Insert Index/Table dialog should pop up
    And I click the OK button
    Then a default Index and Table should be inserted correctly

  Examples:
    | paragraphs            | heading1   | heading2   |
    | Input two paragraphs. | Heading 1  | Heading 2  |