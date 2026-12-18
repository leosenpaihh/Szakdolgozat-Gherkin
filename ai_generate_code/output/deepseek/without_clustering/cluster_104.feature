# Cluster: 104
# AI: DEEPSEEK
# Tesztesetek száma: 5

# Source: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
Feature: List Style Level 3 add Paragraph style

Scenario: The list style of added paragraph style can be imported in AOO and exported successfully
Given launch Apache OpenOffice, new a writer document
Then new successfully
When input some text, enable "styles list" dialog by "F11", and select "Numbering style" in style type list box
Then many styles will be shown in the style box
When select "Bullet 2" style
When click "Modify..." button in the style box, and the "Numbering style" dialog pop up
Then the "paragraph styles" become enabled
When select one paragraph style as "Heading 1" and click "OK" button to close the dialog
Then the "heading 1" is setting successfully
When switch to paragraph style in the style type box, and apply "heading 1" to text
Then apply successfully
When save to odt file and reopen it with AOO, and check the paragraph style
Then the text in the document shown same effect with step 6

# Source: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
Feature: List Style Level 6 Add Paragraph Style

Scenario: The list style of added paragraph style can be imported in AOO and exported successfully
  Given launch Apache OpenOffice, new a writer document
  Then new successfully
  When input some text, enable "styles list" dialog by "F11", and select "Numbering style" in style type list box
  Then many styles will be shown in the style box
  When select "Bullet 3" style
  And click "Modify..." button in the style box, and the "Numbering style" dialog pop up
  Then the "paragraph styles" become enabled
  When select one paragraph style as "Heading 1" and click "OK" button to close the dialog
  Then the "heading 1" is setting successfully
  When switch to paragraph style in the style type box, and apply "heading 1" to text
  Then apply successfully
  When save to odt file and reopen it with AOO, and check the paragraph style
  Then same with setting in step 5

# Source: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
Feature: List style level 2 add paragraph style

  Scenario: The list style of added paragraph style can be imported and exported successfully
    Given launch Apache OpenOffice, new a writer document
    Then new successfully
    When input some text, enable "styles list" dialog by "F11", and select "Numbering style" in style type list box
    Then many styles will be shown in the style box
    When select "Bullet 1" style
    And click "Modify..." button in the style box, and the "Numbering style" dialog pop up
    Then the "paragraph styles" become enabled
    When select one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "heading 1" is setting successfully
    When switch to paragraph style in the style type box, and apply "heading 1" to text
    Then apply successfully
    When save to odt file and reopen it with AOO, and check the paragraph style
    Then the text in the document shown same effect with step 6
    And Manual Importance:

# Source: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
Feature: AOOTest-204 List Style Level 5 add Paragraph style

Scenario: Add and export paragraph style linked to list style
  Given launch Apache OpenOffice, new a writer document
  Then new successfully
  When input some text, enable "styles list" dialog by "F11", and select "Numbering style" in style type list box
  Then many styles will be shown in the style box
  When select "Bullet 3" style
  And click "modify..." button in the style box, and the "Numbering style" dialog pop up
  Then the "paragraph styles" become enabled
  When select one paragraph style as "Heading 1" and click "OK" button to close the dialog
  Then the "heading 1" is setting successfully
  When switch to paragraph style in the style type box, and apply "heading 1" to text
  Then apply successfully
  When save to odt file and reopen it with AOO, and check the paragraph style
  Then the text in the document shown same effect with step 6
  And Manual
  And Importance:

# Source: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html
Feature: List style level 4 add paragraph style

Scenario: Import and export list style of added paragraph style in AOO
Given launch Apache OpenOffice and new a writer document
Then new successfully
When input some text and enable "styles list" dialog by "F11" and select "Numbering style" in style type list box
Then many styles will be shown in the style box
When select "Numbering list 2" style
And click "Modify..." button in the style box and "Numbering style" dialog pop up
Then the "paragraph style" become enabled
When select one paragraph style as "Heading 1" and click "OK" button to close the dialog
Then the "heading 1" is setting successfully
When switch to paragraph style in the style type box and apply "heading 1" to text
Then apply successfully
When save to odt file and reopen it with AOO and check the paragraph style
Then the text in the document shown same effect with step 6
And Manual
And Importance:

