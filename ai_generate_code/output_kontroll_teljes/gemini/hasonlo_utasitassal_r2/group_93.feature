# Csoport: 93
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Table of Contents management

Background:
Given a new text document is opened

Scenario: Verify protection against manual changes in TOC
When I input 10 paragraphs with Heading 1-10 styles
And I insert a Table of Contents with "Protected against manual changes" unchecked
Then the TOC is inserted and allows text modification
When I edit the TOC to check "Protected against manual changes" and set Evaluate to level 5
Then I cannot modify the TOC content

Scenario Outline: Verify TOC creation settings
Given I input 3 paragraphs
And I apply the following setup "<SetupType>"
When I open the Indexes and Tables dialog
And I check "<Setting>" as "<Status>"
Then the TOC is inserted
And the paragraphs are "<Result>" in the TOC
When I reopen the Indexes and Tables dialog
And I check "<Setting>" as "<NewStatus>"
Then the TOC is inserted
And the paragraphs are "<NewResult>" in the TOC

Examples:
| SetupType        | Setting      | Status | Result    | NewStatus | NewResult |
| Index marks      | Index marks  | off    | not in    | on        | in        |
| Heading 1-3 styles | Outline      | off    | not in    | on        | in        |
