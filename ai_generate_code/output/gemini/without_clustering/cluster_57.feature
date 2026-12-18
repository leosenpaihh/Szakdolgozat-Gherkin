# Cluster: 57
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
Feature: Create Table with Column Header in Section

  Scenario: Create a table with column headers repeating across pages within a section
    Given a new text document is created
    And a new section is added to the document
    When the user navigates to Table and selects Insert and then Table
    Then the Create Table dialog pops up
    When the user checks the Column Header check box
    And the user sets Columns to 5
    And the user sets Rows to 5
    And the user checks the Repeats at the top of each page check box
    And the user sets The first n rows to 2
    And the user clicks the OK button
    Then the Create Table dialog closes
    And a table is created in the section successfully
    When the user inputs strings in the first two rows
    Then the input strings have Bold style and Center alignment
    When the user performs Undo and Redo actions
    Then the actions are executed correctly

# Source: AOOTest-697_Create_Table_with_Dont_split_table.html
Feature: Create Table with Don't split table option

Scenario: Create and verify table with Don't split table enabled
Given a new text document is opened
When the user navigates to Table and selects Insert Table
And the user checks the Column Header check box
And the user sets Columns to 5 and Rows to 5
And the user checks the Don't split table option
And the user sets The first n rows to 2
And the user clicks the OK button
Then the Create Table dialog closes and the table is created
And the first two rows have Bold style and Center alignment
When the user inputs enough content in the third row to exceed the page length
Then the entire table is moved to the next page
And Undo and Redo operations function correctly

# Source: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html
Feature: Create Table with Column Header in Frame

Scenario: Create Table with Column Header in Frame
  Given a new text document is created
  And a new frame is inserted in the document
  When I select menu Table then Insert then Table
  Then the Create Table dialog pops up
  And I check the Column Header check box
  And I change Columns and Rows to 5
  And I check the Repeats at the top of each page check box
  And I change the The first n rows to 2
  And I click the OK button
  Then the Create Table dialog closes and the table is created in the frame
  When I input strings in the first two rows
  Then the string style is Bold and the alignment is Center
  When I perform undo and redo operations
  Then the undo and redo actions are performed correctly

