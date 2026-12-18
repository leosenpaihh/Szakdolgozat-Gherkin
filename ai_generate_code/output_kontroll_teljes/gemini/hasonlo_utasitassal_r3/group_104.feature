# Csoport: 104
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html

Feature: List Style Paragraph Style Integration

Background:
Given I have launched Apache OpenOffice and created a new writer document

Scenario Outline: Import and export paragraph styles within list styles
When I input text and enable the styles list dialog by pressing "F11"
And I select "Numbering style" in the style type list box
And I select the "<list_style>" style
And I click "Modify..." to open the "Numbering style" dialog
And I select "Heading 1" as the paragraph style and click "OK"
And I switch to paragraph style and apply "Heading 1" to the text
Then I save the document as an odt file and reopen it
And the document displays the text with the "Heading 1" style correctly applied

Examples:
| list_style |
| Bullet 2 |
| Bullet 3 |
| Bullet 1 |
| Numbering list 2 |
