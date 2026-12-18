# Csoport: 31
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: List Style with Added Paragraph Style

  Background:
    Given the user launches Apache OpenOffice and opens a new writer document

  Scenario Outline: Adding and verifying paragraph style in list style
    When the user inputs some text and enables "style list" by "F11"
    And the user switches to "Numbering styles" and selects "<numbering_style>"
    Then the user can select it
    When the user clicks "Modify..." button in the style list box
    And the "Numbering styles" dialog pops up
    And the user switches to "options" tab and clicks "<level>"
    Then the "paragraph style" is enabled
    When the user selects "<paragraph_style>" and clicks "OK" button to close the dialog
    Then the paragraph style is applied
    When the user switches to "paragraph styles" in the style type box
    And the user applies the paragraph style selected to the text
    Then it applies successfully
    When the user saves to odt file and reopens it with AOO
    Then the paragraph style is the same as the setting in step 4

  Examples:
    | numbering_style      | level   | paragraph_style |
    | Numbering list 4    | level 8 | heading2        |
    | Numbering list 5    | level 10| index           |
