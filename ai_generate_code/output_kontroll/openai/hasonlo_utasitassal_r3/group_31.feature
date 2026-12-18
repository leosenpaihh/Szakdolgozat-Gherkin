# Csoport: 31
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: List Style with Paragraph Style

  Background:
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario Outline: Adding paragraph style to list styles
    When input some text, enable "style list" by "F11", switch to "Numbering styles", and select "<numbering_style>"
    Then "<selection_result>"

    When click "Modify..." button in the style list box, switch to "options" tab, and select "level <level>"
    Then the "paragraph style" becomes enabled

    When select one paragraph style as "<paragraph_style>" and click "ok" button to close the dialog
    Then the paragraph style is applied

    When switch to "paragraph styles" in the style type box and apply the paragraph style selected in step 4 on the text
    Then apply successfully

    When save to odt file and reopen it with AOO, and check the paragraph style
    Then the style is the same as set in step 4

  Examples:
    | numbering_style         | selection_result       | level | paragraph_style |
    | Numbering list 4       | can select it         | 8    | heading2        |
    | Numbering list 5       | select successfully    | 10   | index           |
