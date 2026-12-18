# Cluster: 57
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
Feature: Create Table with Column Header in Section

  Background:
    Given a new text document and a new section in it

  Scenario: Successfully create a table with a column header
    When I select menu Table - Insert - Table
    Then the 'Create Table' dialog pops up
    And I check on 'Column Header' checkbox
    And I change Columns and Rows to '5'
    Then the change is successful
    And I check on 'Repeats at the top of each page'
    And I change 'The first (n) rows' to 2
    Then the change is successful
    And I click the OK button
    Then the 'Create Table' dialog closes and the table is created in the section successfully
    And I input some string in the first two rows
    Then the string's style is 'Bold' and the alignment is 'Center'
    When I undo/redo some times
    Then the undo/redo is correct

# Source: AOOTest-697_Create_Table_with_Dont_split_table.html
Feature: Create Table with Don't Split Table

  Background:
    Given a new text document is opened

  Scenario: User creates a table with specific settings
    When the user selects menu Table -> Insert -> Table
    Then the "Create Table" dialog pops up
    And the user checks the "Column Header" checkbox
    And the user changes Columns and Rows to "5"
    And the user checks the "Don't split table" option
    And the user changes "The first (n) rows" to "2"
    And the user clicks the OK button
    Then the "Create Table" dialog is closed and the table is created successfully
    When the user inputs some string in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    When the user undoes and redoes some changes
    Then the undo/redo works correctly
    When the user moves the table to the bottom of the page
    When the user inputs more string in the third row to exceed the current page
    Then the entire page is moved to the next page successfully
    When the user undoes and redoes some changes
    Then the undo/redo works correctly

# Source: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html
Feature: Create Table with Column Header in Frame

  Background:
    Given a new text document is created
    And a new frame is inserted into the document

  Scenario: Creating a table with a column header
    When the user selects the menu Table -> Insert -> Table
    Then the 'Create Table' dialog pops up
    When the user checks the 'Column Header' checkbox
    And the user changes the number of columns and rows to 5
    Then the change is successful
    When the user checks the 'Repeats at the top of each page' option
    When the user changes 'The first (n) rows' to 2
    Then the change is successful
    When the user clicks the OK button
    Then the 'Create Table' dialog closes and the table is created in the frame successfully
    When the user inputs some string in the first two rows
    Then the string's style is 'Bold' and the alignment is 'Center'
    When the user performs undo and redo multiple times
    Then the undo and redo are executed correctly

