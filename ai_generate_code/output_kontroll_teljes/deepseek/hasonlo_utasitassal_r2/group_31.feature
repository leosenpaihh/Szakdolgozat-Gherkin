# Csoport: 31
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: Add paragraph style to list style and verify export and import

  Background:
    Given Apache OpenOffice has been launched
    And a new writer document has been created

  Scenario Outline: Add paragraph style to list style and verify export and import
    When some text is input
    And the "style list" is enabled by pressing "F11"
    And switched to "<style_type>" type
    And one style list is selected as "<list_style>"
    Then the style list is selected successfully
    When the "Modify..." button is clicked in the style list box
    And the dialog pops up
    And switched to the "options" tab
    And clicked on "<level>"
    Then the "paragraph style" is enabled
    When one paragraph style is selected as "<paragraph_style>"
    And the "ok" button is clicked to close the dialog
    Then the paragraph style is applied
    When switched to "paragraph styles" in the style type box
    And the paragraph style selected is applied on the text
    Then it is applied successfully
    When saved to an odt file and reopened with AOO
    Then the paragraph style is the same as the setting

    Examples:
      | style_type        | list_style       | level  | paragraph_style |
      | Numbering styles  | Numbering list 4 | level 8  | heading2      |
      | Numbering styles  | Numbering list 5 | level 10 | index         |
