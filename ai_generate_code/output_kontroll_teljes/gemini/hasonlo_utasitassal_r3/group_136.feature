# Csoport: 136
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html

Feature: Table of Contents navigation functionality

Background:
Given a new text document with two pages
And two paragraphs are entered on page 1 and two paragraphs are entered on page 2
And the first paragraph is assigned Heading 1 style and the second paragraph is assigned Heading 2 style for both pages

Scenario: Default jumping TOC functionality with save and reopen
When I insert a default Index and Table
And I save the document
And I reopen the document
And I move the mouse over the third TOC item
And I press Ctrl and click the third TOC item
Then it jumps to the first paragraph of page 2

Scenario Outline: Ctrl-Click navigation for Table of Contents items
Given a default Index and Table is inserted
When I move the mouse over the <toc_item> TOC item
And I <action> the <toc_item> TOC item
Then the result should be <expected_result>

Examples:
| toc_item | action | expected_result |
| third | press Ctrl and click | jumping to the first paragraph of page 2 |
| fourth | click | no jumping happened |
| fourth | press Ctrl and click | jumping to the second paragraph of page 2 |
