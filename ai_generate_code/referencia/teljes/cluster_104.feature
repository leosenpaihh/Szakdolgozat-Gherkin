# Cluster: 104
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 5

Feature: Cluster 104

# Source: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
    Scenario: AOOTest-202 List Style-Level 3-add Paragraph style
        Given launch Apache OpenOffice,new a writer document
        Then new successfully
        When input some text,enable "styles list" dialog by "F11",and select "Numbering style" in style type list box
        Then many styles will be shown in the style box
        When select "Bullet 2" style
        When click "Modify..." button in the style box,and the "Numbering style" dialog pop up,
        Then the "paragraph styles" become enabled
        When selelct one paragraph style as "Heading 1" and click "OK" button to close the dialog
        Then the "heading 1 " is setting sucessfully.
        When switch to paragraph style in the style type box, and apply "heading 1" to text
        Then apply successfully
        When save to odt file and reopen it with AOO,and check the paragraph style
        Then the text in the document shown same effect with step 6

# Source: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
    Scenario: AOOTest-205 List Style-Level 6-add Paragraph style
        Given launch Apache OpenOffice,new a writer document
        Then new successfully
        When input some text,enable "styles list" dialog by "F11",and select "Numbering style" in style type list box
        Then many styles will be shown in the style box
        When select "Bullet 3" style
        When click "Modify..."button in the style box,and the "Numbering style" dialog pop up,
        Then the "paragraph styles" become enabled
        When selelct one paragraph style as "Heading 1" and click "OK" button to close the dialog
        Then the "heading 1 " is setting sucessfully.
        When switch to paragraph style in the style type box, and apply "heading 1" to text
        Then apply successfully
        When save to odt file and reopen it with AOO,and check the paragraph style
        Then same with setting in step 5

# Source: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
    Scenario: AOOTest-201 List Style-Level 2-add Paragraph style
        Given launch Apache OpenOffice, new a writer document
        Then new successfully
        When input some text,enable "styles list" dialog by "F11",and select "Numbering style" in style type list box
        Then many styles will be shown in the style box
        When select "Bullet 1" style
        When click "Modify..." button in the style box,and the "Numbering style" dialog pop up,
        Then the "paragraph styles" become enabled
        When selelct one paragraph style as "Heading 1" and click "OK" button to close the dialog
        Then the "heading 1 " is setting sucessfully.
        When switch to paragraph style in the style type box, and apply "heading 1" to text
        Then apply successfully
        When save to odt file and reopen it with AOO,and check the paragraph style
        Then the text in the document shown same effect with step 6

# Source: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
    Scenario: AOOTest-204 List Style-Level 5-add Paragraph style
        Given launch Apache OpenOffice,new a writer document
        Then new successfully
        When input some text,enable "styles list" dialog by "F11",and select "Numbering style" in style type list box
        Then many styles will be shown in the style box
        When select "Bullet 3" style
        When click "modify..." button in the style box,and the "Numbering style" dialog pop up,
        Then the "paragraph styles" become enabled
        When selelct one paragraph style as "Heading 1" and click "OK" button to close the dialog
        Then the "heading 1 " is setting sucessfully.
        When switch to paragraph style in the style type box, and apply "heading 1" to text
        Then apply successfully
        When save to odt file and reopen it with AOO,and check the paragraph style
        Then the text in the document shown same effect with step 6

# Source: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html
    Scenario: AOOTest-203 List Style-Level 4-add Paragraph style
        Given launch Apache OpenOffice,new a writer document
        Then new successfully
        When input some text,enable "styles list" dialog by "F11",and select "Numbering style" in style type list box
        Then many styles will be shown in the style box
        When select "Numbering list 2"style
        When click "Modify..."button in the style box,and "Numbering style" dialog pop up,
        Then the "paragraph style" become enabled
        When selelct one paragraph style as "Heading 1" and click "OK" button to close the dialog
        Then the "heading 1 " is setting sucessfully.
        When switch to paragraph style in the style type box, and apply "heading 1" to text
        Then apply successfully
        When save to odt file and reopen it with AOO,and check the paragraph style
        Then the text in the document shown same effect with step 6
