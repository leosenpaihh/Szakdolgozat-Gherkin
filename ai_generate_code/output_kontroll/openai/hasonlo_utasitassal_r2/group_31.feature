# Csoport: 31
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: List Style with Added Paragraph Style

  Background:
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario Outline: Export and Import List Style with Added Paragraph Style
    When the user inputs some text, enables "style list" by "F11", switches to "Numbering styles", and selects "<numbering_style>"
    Then the user can select it
    When the user clicks "Modify..." button in the style list box, switches to "options" tab, and clicks "level <level>"
    Then the "paragraph style" is enabled
    When the user selects "<paragraph_style>" and clicks "ok" button to close the dialog
    Then the paragraph style is applied
    When the user switches to "paragraph styles" in style type box and applies the paragraph style selected in the previous step to the text
    Then it applies successfully
    When the user saves to an odt file and reopens it with AOO, and checks the paragraph style
    Then it is the same as the setting in the previous step

  Examples:
    | numbering_style        | level | paragraph_style |
    | Numbering list 4      | 8     | heading2        |
    | Numbering list 5      | 10    | index           |
