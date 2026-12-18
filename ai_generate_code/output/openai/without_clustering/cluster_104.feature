# Cluster: 104
# AI: OPENAI
# Tesztesetek száma: 5

# Source: AOOTest-202_List_Style-Level_3-add_Paragraph_style.html
Feature: Import and export paragraph styles in Apache OpenOffice

  Background:
    Given Launch Apache OpenOffice and create a new writer document
    And Input some text, enable "styles list" dialog by "F11", and select "Numbering style" in style type list box

  Scenario: Adding and verifying paragraph style
    When Select "Bullet 2" style
    And Click "Modify..." button in the style box, and the "Numbering style" dialog pops up
    And Select one paragraph style as "Heading 1" and click "OK" button to close the dialog
    And Switch to paragraph style in the style type box, and apply "Heading 1" to text
    And Save to odt file and reopen it with AOO
    Then Check the paragraph style
    And The text in the document shows the same effect as previously set

# Source: AOOTest-205_List_Style-Level_6-add_Paragraph_style.html
Feature: Import and Export List Style of Added Paragraph Style

Background: 
  Given launch Apache OpenOffice, new a writer document
  And new successfully
  When input some text, enable "styles list" dialog by "F11", and select "Numbering style" in style type list box
  Then many styles will be shown in the style box
  And select "Bullet 3" style

Scenario: Successfully import and export paragraph style
  When click "Modify..." button in the style box, and the "Numbering style" dialog pop up
  Then the "paragraph styles" become enabled
  When select one paragraph style as "Heading 1" and click "OK" button to close the dialog
  Then the "heading 1" is setting successfully
  When switch to paragraph style in the style type box, and apply "heading 1" to text
  Then apply successfully
  When save to odt file and reopen it with AOO, and check the paragraph style
  Then same with setting in step 5

# Source: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html
Feature: Import and Export List Style for Paragraph in AOO

  Background:
    Given I launch Apache OpenOffice and create a new writer document

  Scenario: Importing and exporting paragraph style
    When I input some text and enable the "styles list" dialog by "F11"
    Then I should see many styles shown in the style box
    When I select "Bullet 1" style
    When I click the "Modify..." button in the style box
    Then the "Numbering style" dialog should pop up
    And the "paragraph styles" should become enabled
    When I select one paragraph style as "Heading 1" and click the "OK" button to close the dialog
    Then the "heading 1" should be set successfully
    When I switch to paragraph style in the style type box and apply "heading 1" to text
    Then it should apply successfully
    When I save to an odt file and reopen it with AOO
    Then the text in the document should show the same effect as in the previous step

# Source: AOOTest-204_List_Style-Level_5-add_Paragraph_style.html
Feature: Import and Export List Style of Added Paragraph Style in AOO

  Background:
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario: Successfully import and export list style of added paragraph style
    When the user inputs some text and enables the "styles list" dialog by pressing "F11"
    Then many styles will be shown in the style box
    When the user selects the "Bullet 3" style
    And clicks the "modify..." button in the style box
    Then the "Numbering style" dialog pops up
    And the "paragraph styles" become enabled
    When the user selects the "Heading 1" paragraph style and clicks the "OK" button to close the dialog
    Then the "Heading 1" is set successfully
    When the user switches to paragraph style in the style type box and applies "Heading 1" to the text
    Then the application is successful
    When the user saves the document to an ODT file and reopens it with AOO
    Then the text in the document shows the same effect as in the previous step

# Source: AOOTest-203_List_Style-Level_4-add_Paragraph_style.html
Feature: Import and Export Paragraph Style in AOO

  Background:
    Given the user has launched Apache OpenOffice and created a new writer document

  Scenario: Import and export paragraph style successfully
    When the user inputs some text and enables the "styles list" dialog by pressing "F11"
    And the user selects "Numbering style" in the style type list box
    Then many styles will be shown in the style box
    When the user selects "Numbering list 2" style
    And the user clicks "Modify..." button in the style box
    And the "Numbering style" dialog pops up
    Then the "paragraph style" becomes enabled
    When the user selects one paragraph style as "Heading 1" and clicks "OK" button to close the dialog
    Then the "heading 1" is set successfully
    When the user switches to paragraph style in the style type box
    And applies "heading 1" to the text
    Then the application is successful
    When the user saves the document as an ODT file and reopens it with AOO
    Then the text in the document shows the same effect as in the previous step

