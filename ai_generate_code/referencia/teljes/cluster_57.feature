# Cluster: 57
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 57

# Source: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
    Scenario: AOOTest-696 Create Table with Column Header in Section
        Given New a Text Document and then new one Section in it.
        When Select menu Table-)Insert-)Table...
        Then 'Create Table' dialog pops up
        When Check on 'Column Header' check box
        When Change Columns and Rows to '5'
        Then Change successfully
        When Check on 'Repeats at the top of each page'
        When Change the 'The first (n) rows' to 2
        Then Change successfully
        When Click OK button
        Then 'Create Table' dialog closed and the table was created in the section successfully
        When Input some string in the first two rows
        Then The string's style is 'Bold' and the alignment is 'Center'
        When Undo/Redo some times
        Then Undo/Redo correctly

# Source: AOOTest-697_Create_Table_with_Dont_split_table.html
    Scenario: AOOTest-697 Create Table with Dont split table
        Given New a Text Document
        When Select menu Table-)Insert-)Table...
        Then 'Create Table' dialog pops up
        When Check on 'Column Header' check box
        When Change Columns and Rows to '5'
        Then Change successfully
        When Check on 'Don't split table'
        When Change the 'The first (n) rows' to 2
        Then Change successfully
        When Click OK button
        Then 'Create Table' dialog closed and the table was created successfully
        When Input some string in the first two rows
        Then The string's style is 'Bold' and the alignment is 'Center'
        When Undo/Redo some times
        Then Undo/Redo correctly
        When Move the Table to the bottom of the page
        When Input more string in the third rows to let the page can not contains it in the current page.
        Then The entire page was be moved to the next page successfully.
        When Undo/Redo some times
        Then Undo/Redo correctly

# Source: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html
    Scenario: AOOTest-695 Create Table with Column Header in Frame
        Given New a Text Document and then new one Frame in it.
        When Select menu Table-)Insert-)Table...
        Then 'Create Table' dialog pops up
        When Check on 'Column Header' check box
        When Change Columns and Rows to '5'
        Then Change successfully
        When Check on 'Repeats at the top of each page'
        When Change the 'The first (n) rows' to 2
        Then Change successfully
        When Click OK button
        Then 'Create Table' dialog closed and the table was created in the Frame successfully
        When Input some string in the first two rows
        Then The string's style is 'Bold' and the alignment is 'Center'
        When Undo/Redo some times
        Then Undo/Redo correctly
