# Csoport: 28
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-673_Apply_Bullets_from_menu.html
# Teszt: AOOTest-678_Apply_Outline_to_paragraph.html
# Teszt: AOOTest-675_Apply_Graphic_to_paragraph.html
# Teszt: AOOTest-674_Apply_Bullets_from_toolbar.html
# Teszt: AOOTest-676_Apply_Numbering_from_menu.html

Feature: Bullets and Numbering Formatting

Background:
Given a new text document is created
And some paragraphs are input

Scenario Outline: Apply formatting styles from menu
When I select menu "Format" then "Bullets and Numbering" in "<Tab>" tab
Then the "<Style>" style is applied to the paragraph
When I reopen the "Bullets and Numbering" dialog, select another "<NewStyle>", and click OK
Then the new "<NewStyle>" style is applied to the paragraph
When I select multiple paragraphs and apply "<Style>"
Then the "<Style>" style is applied to the paragraphs
When I apply different "<NewStyle>" to other paragraphs
Then the "<NewStyle>" styles are applied to the paragraphs

Examples:
| Tab | Style | NewStyle |
| Bullets | Bullets | Bullets |
| Graphics | Graphic | Graphic |
| Numbering type | Numbering | Numbering |

Scenario: Apply Outline numbering to paragraphs
When I select menu "Format" then "Bullets and Numbering" in "Outline" tab
Then the "Outline" style is applied to the paragraph
And I move the cursor to the end of the paragraph, press Enter, and press Tab key
Then Level 2 is created
And I input text, press Enter, and press Tab key
Then Level 3 is created
And I repeat the level creation process several times
Then sub levels are created
When I select all levels and apply another Outline
Then the "Outline" style is applied to the paragraphs

Scenario: Apply Bullets from toolbar
Given the Context Sensitive bar is shown
When I move the cursor in a paragraph and click "Bullets" icon from toolbar
Then the default Bullets style is applied to the paragraph
When I click "Bullets" icon from toolbar again
Then the Bullets style is removed
When I select multiple paragraphs and click "Bullets" icon from toolbar
Then the default Bullets style is applied to the paragraphs
When I click "Bullets" icon from toolbar again
Then the default Bullets styles are removed
