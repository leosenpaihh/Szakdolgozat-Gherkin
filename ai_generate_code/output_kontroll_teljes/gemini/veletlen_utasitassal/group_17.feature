# Csoport: 17
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-201_List_Style-Level_2-add_Paragraph_style.html

Feature: Table and List Style Management

Scenario: Create Table with Don't split table option
  Given a new text document is open
  When the user navigates to Table then Insert then Table
  And the user checks Column Header
  And the user sets Columns and Rows to 5
  And the user checks Don't split table
  And the user sets The first n rows to 2
  And the user clicks OK
  Then the table is created
  When the user inputs string in the first two rows
  Then the string style is Bold and Center alignment
  When the user performs Undo and Redo
  Then the actions are processed correctly
  When the user moves the table to the bottom of the page
  And the user inputs enough string in the third row to force a page break
  Then the entire table moves to the next page
  When the user performs Undo and Redo
  Then the actions are processed correctly

Scenario: Add Paragraph style to Numbering style
  Given Apache OpenOffice Writer is launched
  And a new document is created
  And the user inputs some text
  And the user opens Styles list via F11
  When the user selects Numbering style
  And the user selects Bullet 1
  And the user clicks Modify
  And the user sets paragraph style to Heading 1 and clicks OK
  And the user switches to paragraph style type
  And the user applies Heading 1 to the text
  And the user saves the document as an odt file
  And the user reopens the file
  Then the text retains the Heading 1 style effect
