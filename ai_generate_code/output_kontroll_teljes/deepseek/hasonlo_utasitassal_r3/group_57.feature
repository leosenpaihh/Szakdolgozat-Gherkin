# Csoport: 57
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Create Table with Header and Repeating Options

Background:
  Given a new Text Document is created

Scenario Outline: Create table with column header and repeating options in <container>
  Given a new Frame is created in the document
  When the user selects menu "Table->Insert->Table..."
  Then the "Create Table" dialog pops up
  When the user checks on "Column Header" check box
  And changes Columns and Rows to "5"
  Then the change is successful
  When the user checks on "Repeats at the top of each page"
  And changes "The first (n) rows" to 2
  Then the change is successful
  When the user clicks OK button
  Then the "Create Table" dialog is closed and the table is created in the <container> successfully
  When the user inputs some string in the first two rows
  Then the string's style is "Bold" and the alignment is "Center"
  When the user performs Undo/Redo some times
  Then Undo/Redo works correctly

  Examples:
    | container |
    | Section   |
    | Frame     |

Scenario: Create table with Don't split table option
  Given a new Text Document is created
  When the user selects menu "Table->Insert->Table..."
  Then the "Create Table" dialog pops up
  When the user checks on "Column Header" check box
  And changes Columns and Rows to "5"
  Then the change is successful
  When the user checks on "Don't split table"
  And changes "The first (n) rows" to 2
  Then the change is successful
  When the user clicks OK button
  Then the "Create Table" dialog is closed and the table is created successfully
  When the user inputs some string in the first two rows
  Then the string's style is "Bold" and the alignment is "Center"
  When the user performs Undo/Redo some times
  Then Undo/Redo works correctly
  When the user moves the Table to the bottom of the page
  And inputs more string in the third rows to let the page cannot contain it in the current page
  Then the entire page is moved to the next page successfully
  When the user performs Undo/Redo some times
  Then Undo/Redo works correctly
