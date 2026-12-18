# Csoport: 31
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: List Style with Added Paragraph Style

  Background:
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario Outline: Exporting and importing the list style with added paragraph style
    When the user inputs some text, enables "style list" by "F11", switches to "Numbering styles", and selects "<numbering_style>"
    Then the user selects the "<level>" in the "Modify..." dialog
    And the user applies the "<paragraph_style>" paragraph style
    When the user saves to an odt file and reopens it with AOO
    Then the paragraph style matches the setting in step 4

    Examples:
      | numbering_style         | level   | paragraph_style |
      | Numbering list 4       | level 8 | heading2        |
      | Numbering list 5       | level 10| index           |
