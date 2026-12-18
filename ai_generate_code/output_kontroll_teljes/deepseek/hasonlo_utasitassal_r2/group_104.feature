# Csoport: 104
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html

Feature: Add paragraph style to list style and verify import/export

  Scenario Outline: Add paragraph style to a list style and verify persistence
    Given I launch Apache OpenOffice and create a new writer document
    And I input some text
    When I enable the "styles list" dialog by "F11"
    And I select "Numbering style" in the style type list box
    Then many styles will be shown in the style box
    When I select "<listStyle>" style
    And I click "Modify..." button in the style box
    Then the "Numbering style" dialog pop up
    And the "paragraph styles" become enabled
    When I select one paragraph style as "Heading 1"
    And I click "OK" button to close the dialog
    Then the "Heading 1" is setting successfully
    When I switch to paragraph style in the style type box
    And I apply "Heading 1" to text
    Then apply successfully
    When I save to odt file and reopen it with AOO
    And I check the paragraph style
    Then the text in the document shown same effect with step 6

    Examples:
      | listStyle        |
      | Bullet 1         |
      | Bullet 2         |
      | Bullet 3         |
      | Numbering list 2 |
