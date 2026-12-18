# Csoport: 57
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Create Table Functionality

  Background:
    Given a new text document

  Scenario: Create Table with Column Header in Section
    When I insert a table
    Then "Create Table" dialog pops up
    And I check on "Column Header" check box
    And I change Columns and Rows to "5"
    Then change successfully
    And I check on "Repeats at the top of each page"
    And I change the "The first (n) rows" to 2
    Then change successfully
    When I click OK button
    Then "Create Table" dialog closed and the table was created in the section successfully
    And I input some string in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    And I undo/redo some times
    Then Undo/Redo correctly

  Scenario: Create Table with Don't Split Table
    When I insert a table
    Then "Create Table" dialog pops up
    And I check on "Column Header" check box
    And I change Columns and Rows to "5"
    And I check on "Don't split table"
    And I change the "The first (n) rows" to 2
    Then change successfully
    When I click OK button
    Then "Create Table" dialog closed and the table was created successfully
    And I input some string in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    And I undo/redo some times
    And I move the table to the bottom of the page
    And I input more string in the third rows to let the page cannot contain it in the current page
    Then the entire page was moved to the next page successfully
    And I undo/redo some times

  Scenario: Create Table with Column Header in Frame
    When I insert a table
    Then "Create Table" dialog pops up
    And I check on "Column Header" check box
    And I change Columns and Rows to "5"
    Then change successfully
    And I check on "Repeats at the top of each page"
    And I change the "The first (n) rows" to 2
    Then change successfully
    When I click OK button
    Then "Create Table" dialog closed and the table was created in the Frame successfully
    And I input some string in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    And I undo/redo some times
