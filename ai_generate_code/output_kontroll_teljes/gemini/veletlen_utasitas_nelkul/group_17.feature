# Csoport: 17
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html

Feature: Create Table with Don't split table

Scenario: Create a table with Don't split table enabled
Given I have a new text document
When I select menu Table then Insert then Table
And I check the Column Header check box
And I change Columns and Rows to 5
And I check Don't split table
And I change the The first n rows to 2
And I click the OK button
Then the Create Table dialog closes and the table is created successfully
When I input some string in the first two rows
Then the string style is Bold and the alignment is Center
When I perform Undo and Redo operations
Then the document updates correctly
When I move the table to the bottom of the page
And I input more string in the third row so it does not fit on the current page
Then the entire table is moved to the next page successfully
When I perform Undo and Redo operations
Then the document updates correctly

Feature: List Style Level 2 add Paragraph style

Scenario: Add and import paragraph style to list style
Given I launch Apache OpenOffice and create a new writer document
When I input some text
And I enable the styles list dialog using F11
And I select Numbering style in the style type list box
And I select Bullet 1 style
And I click the Modify button
And I select Heading 1 as the paragraph style and click OK
And I switch to paragraph style in the style type box
And I apply Heading 1 to the text
And I save the document to an odt file and reopen it
Then the text in the document shows the same effect as the applied style
