# Csoport: 31
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: List Style Paragraph Style Integration

  Background:
    Given I launch Apache OpenOffice and create a new writer document

  Scenario Outline: Verify list style with added paragraph style can be exported and imported
    When I input some text and enable style list by pressing F11
    And I switch to Numbering styles type and select <list_style>
    And I click Modify button and switch to options tab
    And I select <level>
    And I select <paragraph_style> as the paragraph style and click ok
    And I switch to paragraph styles and apply the selected style to the text
    And I save the document as an odt file and reopen it
    Then the paragraph style should be the same as the setting applied in the dialog

    Examples:
      | list_style       | level   | paragraph_style |
      | Numbering list 4 | level 8 | heading2        |
      | Numbering list 5 | level 10| index           |
