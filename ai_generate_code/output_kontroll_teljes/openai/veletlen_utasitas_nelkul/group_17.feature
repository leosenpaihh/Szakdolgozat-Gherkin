# Csoport: 17
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html

Feature: Create Table with Specific Options

  Background:
    Given I launch Apache OpenOffice and create a new text document

  Scenario: Create table with 'Don't split table' option
    When I select menu "Table" and then "Insert" and then "Table"
    Then "Create Table" dialog pops up
    When I check on "Column Header" check box
    And I change Columns and Rows to "5"
    And I check on "Don't split table"
    And I change the "The first (n) rows" to 2
    Then change successfully
    When I click OK button
    Then "Create Table" dialog closed and the table was created successfully
    When I input some string in the first two rows
    Then The string's style is "Bold" and the alignment is "Center"
    When I undo/redo some times
    Then Undo/Redo correctly
    When I move the Table to the bottom of the page
    When I input more string in the third rows to let the page cannot contain it in the current page
    Then The entire page was moved to the next page successfully
    When I undo/redo some times
    Then Undo/Redo correctly
    And I provide manual and importance

Feature: List Style-Level 2 add Paragraph style

  Background:
    Given I launch Apache OpenOffice and create a new writer document

  Scenario: Import and export list style of added paragraph style
    When I input some text, enable "styles list" dialog by "F11", and select "Numbering style" in style type list box
    Then many styles will be shown in the style box
    When I select "Bullet 1" style
    When I click "Modify..." button in the style box
    Then the "Numbering style" dialog pops up
    And the "paragraph styles" become enabled
    When I select one paragraph style as "Heading 1" and click "OK" button to close the dialog
    Then the "Heading 1" is set successfully
    When I switch to paragraph style in the style type box and apply "Heading 1" to text
    Then apply successfully
    When I save to odt file and reopen it with AOO
    Then the text in the document shows the same effect as in step 6
    And I provide manual and importance
