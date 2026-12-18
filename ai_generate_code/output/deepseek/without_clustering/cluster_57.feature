# Cluster: 57
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
Feature: Create Table with Column Header in Section

  Scenario: Create a table with column header and repeat rows at top of each page
    Given New a Text Document and then new one Section in it.
    When Select menu Table->Insert->Table...
    Then 'Create Table' dialog pops up
    When Check on 'Column Header' check box
    And Change Columns and Rows to '5'
    Then Change successfully
    When Check on 'Repeats at the top of each page'
    And Change the 'The first (n) rows' to 2
    Then Change successfully
    When Click OK button
    Then 'Create Table' dialog closed and the table was created in the section successfully
    When Input some string in the first two rows
    Then The string's style is 'Bold' and the alignment is 'Center'
    When Undo/Redo some times
    Then Undo/Redo correctly

# Source: AOOTest-697_Create_Table_with_Dont_split_table.html
Feature: Create table with Don't split table

  Scenario: Create table with Don't split table option and verify behavior
    Given New a Text Document
    When Select menu   Table-)Insert-)Table...
    Then 'Create Table' dialog pops up
    When Check on 'Column Header' check box
    And Change Columns and Rows to '5'
    Then Change successfully
    When Check on 'Don't split table'
    And Change the 'The first (n) rows' to 2
    Then Change successfully
    When Click OK button
    Then 'Create Table' dialog closed and the table was created successfully
    When Input some string in the first two rows
    Then The string's style is 'Bold' and the alignment is 'Center'
    When Undo/Redo some times 
    Then Undo/Redo correctly
    When Move the Table to the bottom of the page
    And Input more string in the third rows to let the page can not contains it in the current page.
    Then The entire page was be moved to the next page successfully.
    When Undo/Redo some times 
    Then Undo/Redo correctly
    And Manual
    And Importance:

# Source: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html
Feature: Create Table with Column Header in Frame

  Scenario: Create a table with column header in a frame
    Given a new Text Document is created and then a new Frame is inserted in it
    When the user selects menu Table -> Insert -> Table...
    Then the Create Table dialog pops up
    When the user checks on the Column Header check box
    And changes Columns and Rows to 5
    Then the columns and rows are changed successfully
    When the user checks on Repeats at the top of each page
    And changes The first (n) rows to 2
    Then the value is changed successfully
    When the user clicks the OK button
    Then the Create Table dialog is closed and the table is created in the Frame successfully
    When the user inputs some string in the first two rows
    Then the string's style is Bold and the alignment is Center
    When the user performs Undo/Redo some times
    Then Undo/Redo works correctly

