# Csoport: 104
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html

Feature: List Style Paragraph Association

Background:
Given I have launched Apache OpenOffice and created a new writer document

Scenario Outline: Verify adding paragraph style to list style at various levels
Given I input some text and enable the styles list dialog by pressing "F11"
And I select "Numbering style" in the style type list box
When I select the "<ListStyle>" style
And I click the "Modify..." button
And I select "Heading 1" as the paragraph style and click "OK"
And I switch to the paragraph style type box and apply "Heading 1" to the text
And I save the document to an ODT file
And I reopen the file with Apache OpenOffice
Then the paragraph style settings should be preserved and applied successfully

Examples:
| ListStyle         |
| Bullet 2          |
| Bullet 3          |
| Bullet 1          |
| Numbering list 2  |
