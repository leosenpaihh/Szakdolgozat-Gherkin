# Csoport: 65
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1959_Animation-Extrance-Color_Typewriter_Effect.html
# Teszt: AOOTest-345_Sort_Options_Include_formats.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html

Feature: OpenOffice Verification Tests

Scenario: Verify OOXML Color Typewriter Effect support
Given I have an apache.org account to access the test data repository
And I download the sample document FFCMS2007FFCSD_Animation_ColorTypewriter0010.pptx
When I open the document in AOO
Then it should open successfully
And the animation effect should be displayed the same as in MS PowerPoint

Scenario Outline: Verify Sort Options including formatting
Given I have launched the application and created a spreadsheet document
And I have input data with different currency formats
When I select <SortBy> in the sort dialog and choose <Order>
Then the data should be sorted <Order> and <FormatStatus>
And undo and redo operations work correctly
Examples:
| SortBy | Order | FormatStatus |
| Units | Ascending | include its format |
| Units | Ascending | without its format |

Scenario: Verify Built-in TOC Modern style
Given I have downloaded the sample TOC document
When I check the TOC in the first page
Then the TOC in AOO should match the MS Word 2003 style
And the jump function should work correctly by using Ctrl+Click
When I update the TOC
Then the TOC after update should remain the same as before the update
