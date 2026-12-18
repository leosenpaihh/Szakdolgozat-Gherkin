# Cluster: 31
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 31

# Source: AOOTest-207_List_Style-Level_8-add_Paragraph_style.html
    Scenario: AOOTest-207 List Style-Level 8-add Paragraph style
        Given launch Apache OpenOffice and new a writer document
        Then new successfully
        When input some text,enable "style list" by "F11",switch to "Numbering styles" type,and select one style list as "Numbering list 4"
        Then can select it
        When click "Modify..." button in th style list box,and the "Numbering styles" dialog pop up,switch to "options" tab,click "level 8"
        Then the "paragraph style" enabled
        When select one paragraph style as "heading2" ot other,click "ok" button to close dialog
        Then the paragraph style is applied
        When switch to "paragraph styles" in style type box,and applied the paragraph style selected in step 5 to apply on the text
        Then apply successfully
        When save to odt file and reopen it with AOO,and check the paragraph style
        Then same with setting in step 4

# Source: AOOTest-209_List_Style-Level_10-add_Paragraph_style.html
    Scenario: AOOTest-209 List Style-Level 10-add Paragraph style
        Given launch Apache OpenOffice and new a writer document
        Then new successfully
        When input some text,and enable "style list" by "F11",switch to "Numbering styles",and select one style as "Numbering list 5"
        Then select successfully
        When click "Modify..." button to enable "Numbering style" dialog,switch to "options" tab,and select "level 10"
        Then the "paragraph style" become enabled
        When select one paragraph style as "index" or other styles,and click "ok" button to close the dialog
        Then the paragraph style is applied on the lelvel 10
        When switch to "paragraph style" in the style list box,and apply the paragraph style selected in step 4 on the text
        Then apply successfully
        When save to odt file and reopen it with AOO,and check the paragraph style
        Then same with setting in step 4
