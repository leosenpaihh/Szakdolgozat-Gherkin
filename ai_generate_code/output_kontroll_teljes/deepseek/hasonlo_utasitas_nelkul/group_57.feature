# Csoport: 57
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Create Table with Column Header and Page Repeat Options

Scenario: Create a table with column header in a section
Given a new Text Document with a new Section
When the user selects menu Table-Insert-Table
Then the Create Table dialog pops up
When the user checks the Column Header checkbox
And changes Columns and Rows to 5
Then the changes are applied successfully
When the user checks Repeats at the top of each page
And changes The first (n) rows to 2
Then the changes are applied successfully
When the user clicks OK
Then the Create Table dialog closes and the table is created in the section successfully
When the user inputs some string in the first two rows
Then the string's style is Bold and the alignment is Center
When the user performs Undo/Redo some times
Then Undo/Redo works correctly

Scenario: Create a table with Don't split table option
Given a new Text Document
When the user selects menu Table-Insert-Table
Then the Create Table dialog pops up
When the user checks the Column Header checkbox
And changes Columns and Rows to 5
Then the changes are applied successfully
When the user checks Don't split table
And changes The first (n) rows to 2
Then the changes are applied successfully
When the user clicks OK
Then the Create Table dialog closes and the table is created successfully
When the user inputs some string in the first two rows
Then the string's style is Bold and the alignment is Center
When the user performs Undo/Redo some times
Then Undo/Redo works correctly
When the user moves the Table to the bottom of the page
And inputs more string in the third row so the page cannot contain it in the current page
Then the entire page is moved to the next page successfully
When the user performs Undo/Redo some times
Then Undo/Redo works correctly

Scenario: Create a table with column header in a frame
Given a new Text Document with a new Frame
When the user selects menu Table-Insert-Table
Then the Create Table dialog pops up
When the user checks the Column Header checkbox
And changes Columns and Rows to 5
Then the changes are applied successfully
When the user checks Repeats at the top of each page
And changes The first (n) rows to 2
Then the changes are applied successfully
When the user clicks OK
Then the Create Table dialog closes and the table is created in the Frame successfully
When the user inputs some string in the first two rows
Then the string's style is Bold and the alignment is Center
When the user performs Undo/Redo some times
Then Undo/Redo works correctly
