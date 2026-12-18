# Csoport: 104
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html

Feature: List style add paragraph style

  Scenario Outline: Add paragraph style to list style and verify import and export
    Given I launch Apache OpenOffice and create a new writer document
    And I input some text
    When I enable the styles list dialog by pressing F11 and select Numbering style in the style type list box
    And I select "<listStyle>" style
    And I click the Modify button to open the Numbering style dialog
    Then the paragraph styles option becomes enabled
    When I select "<paragraphStyle>" as the paragraph style and click OK
    Then the paragraph style is set successfully
    When I switch to paragraph style in the style type box and apply "<paragraphStyle>" to the text
    Then the paragraph style is applied successfully
    When I save to an odt file and reopen it with AOO
    Then the paragraph style shows the same effect as in step 6

    Examples:
      | listStyle         | paragraphStyle |
      | Bullet 1          | Heading 1      |
      | Bullet 2          | Heading 1      |
      | Numbering list 2  | Heading 1      |
      | Bullet 3          | Heading 1      |
