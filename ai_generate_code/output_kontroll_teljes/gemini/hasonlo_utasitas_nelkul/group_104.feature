# Csoport: 104
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
# Teszt: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
# Teszt: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
# Teszt: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html

Feature: List Style Paragraph Style Integration

  Background:
    Given I launch Apache OpenOffice
    And I create a new writer document

  Scenario Outline: Import and export list style with paragraph style
    When I input some text
    And I enable the "styles list" dialog by pressing "F11"
    And I select "Numbering style" in the style type list box
    And I select "<list_style>" style
    And I click "Modify..." button in the style box
    Then the "paragraph styles" become enabled
    When I select one paragraph style as "Heading 1"
    And I click "OK" button to close the dialog
    Then "Heading 1" is set successfully
    When I switch to paragraph style in the style type box
    And I apply "Heading 1" to text
    And I save to an odt file and reopen it with AOO
    Then the text in the document shows the same effect as the applied style

    Examples:
      | list_style        |
      | Bullet 2          |
      | Bullet 3          |
      | Bullet 1          |
      | Numbering list 2  |
