# Csoport: 31
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: List style with added paragraph style export and import

  Background:
    Given launch Apache OpenOffice and new a writer document
    And the document is created successfully

  Scenario Outline: Export and import list style with paragraph style added at level <level>
    Given input some text and enable "style list" by "F11"
    When switch to "Numbering styles" type and select style list "<list_style>"
    Then the style list is selected successfully
    When click "Modify..." button in the style list box
    And the "Numbering styles" dialog pops up
    And switch to "options" tab and click "level <level>"
    Then the "paragraph style" is enabled
    When select paragraph style "<paragraph_style>" and click "ok" button to close dialog
    Then the paragraph style is applied
    When switch to "paragraph styles" in style type box and apply the paragraph style selected in step 4 to the text
    Then the paragraph style is applied successfully
    When save to odt file and reopen it with AOO and check the paragraph style
    Then the paragraph style is the same as the setting in step 4

    Examples:
      | level | list_style       | paragraph_style |
      | 8     | Numbering list 4 | heading2        |
      | 10    | Numbering list 5 | index           |
