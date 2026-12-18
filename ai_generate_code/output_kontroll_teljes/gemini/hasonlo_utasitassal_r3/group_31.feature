# Csoport: 31
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: List Style Paragraph Style Integration

  Background:
    Given I launch Apache OpenOffice and create a new writer document

  Scenario Outline: Verify list style with added paragraph style can be exported and imported
    When I input some text
    And I enable "style list" by "F11"
    And I switch to "Numbering styles" type
    And I select one style list as "<list_style>"
    And I click "Modify..." button to open the "Numbering styles" dialog
    And I switch to "options" tab
    And I click "<level>"
    And I select one paragraph style as "<paragraph_style>"
    And I click "ok" button to close dialog
    And I switch to "paragraph styles" in style type box
    And I apply the paragraph style "<paragraph_style>" to the text
    And I save to odt file and reopen it with AOO
    Then the paragraph style should be the same as setting in step 4

    Examples:
      | list_style      | level   | paragraph_style |
      | Numbering list 4 | level 8 | heading2        |
      | Numbering list 5 | level 10 | index           |
