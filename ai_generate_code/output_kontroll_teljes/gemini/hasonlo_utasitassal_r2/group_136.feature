# Csoport: 136
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-659_Default_jumping_TOC--Save_and_open_for_TOC.html
# Teszt: AOOTest-654_Default_jumping_TOC--CtrlClick_will_do_jumping_in_multi-pages.html

Feature: Table of Contents navigation

Background:
Given a new text document is created with two pages
And two paragraphs are input on page 1 and two paragraphs on page 2
And the first paragraph on both pages is assigned Heading 1 style
And the second paragraph on both pages is assigned Heading 2 style
When I insert a default Index and Table

Scenario: Default jumping for TOC after save and reopen
Given I save the document
And I reopen the document
When I press Ctrl and click the third TOC item
Then the cursor jumps to the first paragraph of page 2

Scenario Outline: Ctrl+Click navigation in multi-page TOC
When I press Ctrl and click the <TOC_item>
Then the cursor jumps to the <Target_paragraph>

Examples:
| TOC_item | Target_paragraph |
| third TOC item | first paragraph of page 2 |
| fourth TOC item | second paragraph of page 2 |

Scenario: Normal click does not trigger jump
When I click the fourth TOC item without pressing Ctrl
Then no jumping occurs
