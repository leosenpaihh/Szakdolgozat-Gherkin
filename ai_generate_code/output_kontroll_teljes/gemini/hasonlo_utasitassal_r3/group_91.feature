# Csoport: 91
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-200_List_Style-Level_1-add_Paragraph_style.html
# Teszt: AOOTest-206_List_Style-Level_7-add_Paragraph_style.html
# Teszt: AOOTest-208_List_Style-Level_9-add_Paragraph_style.html
# Teszt: AOOTest-210_List_Style-defined_list-add_Paragraph_style.html

Feature: List Style Paragraph Modification and Persistence

Background:
Given I have launched Apache OpenOffice and created a new writer document

Scenario Outline: Modify existing list style and verify persistence
Given I enable "Styles and Formatting" dialog using "F11"
And I select the "List style" from the toolbar
When I select the "<style_name>" style
And I modify the numbering style to a different one from the "Numbering" list box
And I apply the style "<style_name>" to the selected text
And I promote the paragraphs to level <level> by clicking the promote button <clicks> times
And I save the document as an odt file and reopen it
Then the numbering in the document should remain consistent with the modified style

Examples:
| style_name | level | clicks |
| Numbering list 1 | 1 | 0 |
| List 4 | 7 | 6 |
| List 5 | 9 | 8 |

Scenario: Create and apply a new paragraph style with custom list formatting
Given I enable "Styles and Formatting" dialog using "F11"
When I create a new paragraph style named "NEW_Paragraph"
And I modify "NEW_Paragraph" to set "Outline level" to "Level 1" and "Number Style" to "Numbering 1"
And I apply "NEW_Paragraph" style to some paragraphs
And I save the document as an odt file and reopen it
Then the numbering in the document should reflect the "NEW_Paragraph" settings
