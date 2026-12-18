# Csoport: 93
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-669_TOC_-_Type_-_Table_of_Contents.html
# Teszt: AOOTest-663_TOC_-_Create_from_-_Index_marks.html
# Teszt: AOOTest-664_TOC_-_Create_from_-_Outline.html

Feature: Table of Contents management

Background:
Given a new Text Document

Scenario: TOC protection settings
Given I input 10 paragraphs
And I apply styles Heading 1 through 10 to each paragraph
When I insert a Table of Contents with "Protected against manual changes" unchecked
Then I can modify the text of the TOC
When I edit the TOC and check "Protected against manual changes"
And I set "Evaluate up to level" to 5
Then I cannot modify the TOC content

Scenario Outline: Create Table of Contents from specific sources
Given I input 3 paragraphs
And I prepare the paragraphs for "<SourceType>"
When I open the Indexes and Tables dialog
And I uncheck "<SourceType>"
Then the TOC is inserted without the 3 paragraphs
When I edit the TOC and check "<SourceType>"
Then the TOC is inserted with the 3 paragraphs

Examples:
| SourceType    |
| Index marks   |
| Outline       |
