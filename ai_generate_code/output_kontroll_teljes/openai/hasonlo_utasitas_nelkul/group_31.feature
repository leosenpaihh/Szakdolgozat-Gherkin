# Csoport: 31
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
# Teszt: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html

Feature: List Style with Added Paragraph Style

  Background:
    Given launch Apache OpenOffice and new a writer document
    And input some text, enable "style list" by "F11", switch to "Numbering styles" type

  Scenario: Export and import list style with added paragraph style
    When select one style list as "Numbering list 4"
    Then can select it
    And click "Modify..." button in the style list box
    And the "Numbering styles" dialog pop up
    And switch to "options" tab
    And click "level 8"
    Then the "paragraph style" enabled
    And select one paragraph style as "heading2" or other
    And click "ok" button to close dialog
    Then the paragraph style is applied
    And switch to "paragraph styles" in style type box
    And apply the paragraph style selected in step 5 to apply on the text
    Then apply successfully
    And save to odt file and reopen it with AOO
    And check the paragraph style
    Then same with setting in step 4

  Scenario: Import and export list style with added paragraph style
    When select one style as "Numbering list 5"
    Then select successfully
    And click "Modify..." button to enable "Numbering style" dialog
    And switch to "options" tab
    And select "level 10"
    Then the "paragraph style" become enabled
    And select one paragraph style as "index" or other styles
    And click "ok" button to close the dialog
    Then the paragraph style is applied on the level 10
    And switch to "paragraph style" in the style list box
    And apply the paragraph style selected in step 4 on the text
    Then apply successfully
    And save to odt file and reopen it with AOO
    And check the paragraph style
    Then same with setting in step 4
