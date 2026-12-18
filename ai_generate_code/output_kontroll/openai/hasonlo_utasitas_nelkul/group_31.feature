# Csoport: 31
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: List Style with Added Paragraph Style Export and Import

  Background:
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario: Adding Paragraph Style to Level 8 List Style
    When the user inputs some text, enables "style list" by "F11", switches to "Numbering styles", and selects "Numbering list 4"
    Then the user can select it
    When the user clicks "Modify..." button in the style list box, the "Numbering styles" dialog pops up, switches to "options" tab, and clicks "level 8"
    Then the "paragraph style" is enabled
    When the user selects "heading2" as the paragraph style and clicks "ok" button to close the dialog
    Then the paragraph style is applied
    When the user switches to "paragraph styles" in the style type box and applies the selected paragraph style to the text
    Then the style is applied successfully
    When the user saves the document as an odt file and reopens it with AOO
    Then the paragraph style is the same as the setting in the previous step

  Scenario: Adding Paragraph Style to Level 10 List Style
    When the user inputs some text, enables "style list" by "F11", switches to "Numbering styles", and selects "Numbering list 5"
    Then the user selects successfully
    When the user clicks "Modify..." button to enable "Numbering style" dialog, switches to "options" tab, and selects "level 10"
    Then the "paragraph style" becomes enabled
    When the user selects "index" as the paragraph style and clicks "ok" button to close the dialog
    Then the paragraph style is applied on level 10
    When the user switches to "paragraph style" in the style list box and applies the selected paragraph style to the text
    Then the style is applied successfully
    When the user saves the document as an odt file and reopens it with AOO
    Then the paragraph style is the same as the setting in the previous step
