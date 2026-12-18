# Cluster: 136
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Table of Contents navigation

Background:
Given a new text document with two pages
And input two paragraphs on page 1 and two paragraphs on page 2
And assign the first paragraph to Heading 1 and the second to Heading 2 on both pages
And insert a default Index and Table

Scenario: Save and reopen document allows TOC navigation
When I save the document
And I reopen the document
And I move the mouse to the third TOC item
And I press Ctrl and click the third TOC item
Then it jumps to the first paragraph of page 2

Scenario Outline: TOC navigation behavior with Ctrl key
When I move the mouse to the <item_number> TOC item
And I perform <action>
Then <result>

Examples:
| item_number | action | result |
| third | press Ctrl and click the item | it jumps to the first paragraph of page 2 |
| fourth | click the item | no jumping happens |
| fourth | press Ctrl and click the item | it jumps to the second paragraph of page 2 |