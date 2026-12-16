# Cluster: 31
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
Feature: List Style Level 8 add Paragraph style

Scenario: The list style with added paragraph style can be exported and imported in AOO
Given launch Apache OpenOffice and new a writer document
When input some text,enable "style list" by "F11",switch to "Numbering styles" type,and select one style list as "Numbering list 4"
And click "Modify..." button in th style list box,and the "Numbering styles" dialog pop up,switch to "options" tab,click "level 8"
And select one paragraph style as "heading2" ot other,click "ok" button to close dialog
And switch to "paragraph styles" in style type box,and applied the paragraph style selected in step 5 to apply on the text
Then save to odt file and reopen it with AOO,and check the paragraph style
And the paragraph style is same with setting in step 4

# Source: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html
Feature: List Style Level 10 add Paragraph style

  Scenario: The list style with added paragraph style can be imported and exported in AOO
    Given launch Apache OpenOffice and new a writer document
    When input some text,and enable "style list" by "F11",switch to "Numbering styles",and select one style as "Numbering list 5"
    And click "Modify..." button to enable "Numbering style" dialog,switch to "options" tab,and select "level 10"
    And select one paragraph style as "index" or other styles,and click "ok" button to close the dialog
    And switch to "paragraph style" in the style list box,and apply the paragraph style selected in step 4 on the text
    Then save to odt file and reopen it with AOO,and check the paragraph style
    And the result is the same with setting in step 4

