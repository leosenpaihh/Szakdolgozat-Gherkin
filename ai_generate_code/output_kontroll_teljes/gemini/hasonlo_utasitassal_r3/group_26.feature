# Csoport: 26
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-660_TOC_-_Background_-_Color.html
# Teszt: AOOTest-665_TOC_-_Entries_Structures.html
# Teszt: AOOTest-661_TOC_-_Background_-_Graphic.html

Feature: Table of Contents customization

Background:
Given a new text document with three paragraphs styled as Heading 1, Heading 2, and Heading 3

Scenario: TOC Background Color
When I open the Indexes and Tables dialog
And I select the Background tab
And I select a color and click OK
Then a TOC is inserted with the selected background color
When I edit the TOC
And I select the Background tab
And I select a different color and click OK
Then the TOC background color is updated successfully

Scenario Outline: TOC Entries Structures
When I open the Indexes and Tables dialog
And I select the Entries tab
And I select Level 1
And I click the <Button> button in Structure
And I change Fill character to <Character> and click OK
Then a TOC is inserted with <Character> as the fill character
When I edit the TOC
And I select the Entries tab
And I apply a different style to the structure buttons and click OK
Then the TOC structure is updated successfully

Examples:
| Button | Character |
| T | _ |

Scenario: TOC Background Graphic
When I open the Indexes and Tables dialog
And I select the Background tab
And I select Graphic as the background type
Then a TOC is inserted with a graphic background
When I edit the TOC
And I select the Background tab
And I select the Area option and click OK
Then the TOC background is covered by the stretched graphic
When I edit the TOC
And I select the Background tab
And I select Position and set it to Left and click OK
Then the background graphic position is updated successfully
