# Csoport: 104
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html

Feature: List Style Management in Apache OpenOffice

  Background: 
    Given launch Apache OpenOffice, new a writer document 
    And input some text, enable "styles list" dialog by "F11", and select "Numbering style" in style type list box 

  Scenario: Add Paragraph Style with Bullet 2
    When select "Bullet 2" style 
    And click "Modify..." button in the style box, and the "Numbering style" dialog pop up 
    And select one paragraph style as "Heading 1" and click "OK" button to close the dialog 
    And switch to paragraph style in the style type box, and apply "heading 1" to text 
    And save to odt file and reopen it with AOO, and check the paragraph style 
    Then the text in the document shown same effect with step 6 

  Scenario: Add Paragraph Style with Bullet 3
    When select "Bullet 3" style 
    And click "Modify..." button in the style box, and the "Numbering style" dialog pop up 
    And select one paragraph style as "Heading 1" and click "OK" button to close the dialog 
    And switch to paragraph style in the style type box, and apply "heading 1" to text 
    And save to odt file and reopen it with AOO, and check the paragraph style 
    Then the text in the document shown same effect with step 6 

  Scenario: Add Paragraph Style with Bullet 1
    When select "Bullet 1" style 
    And click "Modify..." button in the style box, and the "Numbering style" dialog pop up 
    And select one paragraph style as "Heading 1" and click "OK" button to close the dialog 
    And switch to paragraph style in the style type box, and apply "heading 1" to text 
    And save to odt file and reopen it with AOO, and check the paragraph style 
    Then the text in the document shown same effect with step 6 

  Scenario: Add Paragraph Style with Bullet 3 (Level 5)
    When select "Bullet 3" style 
    And click "modify..." button in the style box, and the "Numbering style" dialog pop up 
    And select one paragraph style as "Heading 1" and click "OK" button to close the dialog 
    And switch to paragraph style in the style type box, and apply "heading 1" to text 
    And save to odt file and reopen it with AOO, and check the paragraph style 
    Then the text in the document shown same effect with step 6 

  Scenario: Add Paragraph Style with Numbering List 2
    When select "Numbering list 2" style 
    And click "Modify..." button in the style box, and "Numbering style" dialog pop up 
    And select one paragraph style as "Heading 1" and click "OK" button to close the dialog 
    And switch to paragraph style in the style type box, and apply "heading 1" to text 
    And save to odt file and reopen it with AOO, and check the paragraph style 
    Then the text in the document shown same effect with step 6
