# Cluster: 104
# AI: GEMINI
# Tesztesetek száma: 5

# Source: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
Feature: List Style Level 3 add Paragraph style

Scenario: Verify list style level 3 can be imported and exported successfully in Apache OpenOffice
Given launch Apache OpenOffice
And new a writer document
When I input some text
And enable "styles list" dialog by "F11"
And select "Numbering style" in style type list box
Then many styles will be shown in the style box
When I select "Bullet 2" style
And click "Modify..." button in the style box
Then the "Numbering style" dialog pop up
And the "paragraph styles" become enabled
When I select "Heading 1" as paragraph style
And click "OK" button to close the dialog
Then the "heading 1" is setting successfully
When I switch to paragraph style in the style type box
And apply "heading 1" to text
Then apply successfully
When I save to odt file and reopen it with AOO
And check the paragraph style
Then the text in the document shown same effect with step 6

# Source: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
Feature: AOOTest-205_List_Style-Level_6-add_Paragraph_style

Scenario: Import and export list style with added paragraph style in AOO
Given launch Apache OpenOffice
And new a writer document
Then new successfully
When input some text
And enable "styles list" dialog by "F11"
And select "Numbering style" in style type list box
Then many styles will be shown in the style box
When select "Bullet 3" style
And click "Modify..." button in the style box
Then the "Numbering style" dialog pop up
And the "paragraph styles" become enabled
When select one paragraph style as "Heading 1"
And click "OK" button to close the dialog
Then the "heading 1" is setting successfully
When switch to paragraph style in the style type box
And apply "heading 1" to text
Then apply successfully
When save to odt file and reopen it with AOO
And check the paragraph style
Then same with setting in step 5

# Source: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
Feature: List Style Level 2 add Paragraph style

  Scenario: The list style of added paragraph style can be imported in AOO and exported successfully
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

# Source: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
Feature: AOOTest-204_List_Style-Level_5-add_Paragraph_style

  Background:
    Given I launch Apache OpenOffice
    And I create a new writer document

  Scenario: The list style of added paragraph style can be imported in AOO, and exported successfully
    Given I input some text
    And I enable the "styles list" dialog by pressing "F11"
    And I select "Numbering style" in the style type list box
    When I select "Bullet 3" style
    And I click "modify..." button in the style box
    Then the "Numbering style" dialog pops up
    And the "paragraph styles" become enabled
    When I select "Heading 1" as the paragraph style
    And I click "OK" button to close the dialog
    Then the "Heading 1" is set successfully
    When I switch to paragraph style in the style type box
    And I apply "Heading 1" to the text
    And I save the document to an odt file
    And I reopen it with AOO
    Then the text in the document shows the same effect as before saving

# Source: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html
Feature: List style level 4 paragraph style import and export

  Scenario: Verify list style level 4 paragraph style can be imported and exported in Apache OpenOffice
    Given I launch Apache OpenOffice
    And I create a new writer document
    When I input some text
    And I enable the "styles list" dialog by pressing "F11"
    And I select "Numbering style" in the style type list box
    Then many styles are shown in the style box
    When I select "Numbering list 2" style
    And I click the "Modify..." button in the style box
    Then the "Numbering style" dialog pops up
    And the "paragraph style" becomes enabled
    When I select the paragraph style "Heading 1"
    And I click the "OK" button to close the dialog
    Then the "Heading 1" is set successfully
    When I switch to paragraph style in the style type box
    And I apply "Heading 1" to the text
    Then the style is applied successfully
    When I save the document to an ODT file
    And I reopen it with Apache OpenOffice
    Then the text in the document shows the same effect as step 6

