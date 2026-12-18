# Csoport: 104
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html

Feature: Add Paragraph Style in AOO

  Background:
    Given launch Apache OpenOffice, new a writer document
    Then new successfully
    And input some text, enable "styles list" dialog by "F11", and select "Numbering style" in style type list box
    Then many styles will be shown in the style box

  Scenario Outline: Add Paragraph Style with different bullet styles
    Given select "<Bullet_type>" style
    When click "Modify..." button in the style box, and the "Numbering style" dialog pop up
    Then the "paragraph styles" become enabled
    And select one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "heading 1" is setting successfully
    And switch to paragraph style in the style type box, and apply "heading 1" to text
    Then apply successfully
    And save to odt file and reopen it with AOO, and check the paragraph style
    Then the text in the document shown same effect with step 6

  Examples:
    | Bullet_type          |
    | Bullet 1            |
    | Bullet 2            |
    | Bullet 3            |
    | Numbering list 2    |
