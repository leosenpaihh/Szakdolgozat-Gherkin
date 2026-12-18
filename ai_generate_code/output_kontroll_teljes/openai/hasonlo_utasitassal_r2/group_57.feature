# Csoport: 57
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-696_Create_Table_with_Column_Header_in_Section.html
# Teszt: AOOTest-697_Create_Table_with_Dont_split_table.html
# Teszt: AOOTest-695_Create_Table_with_Column_Header_in_Frame.html

Feature: Create Table Functionality

  Background:
    Given I have a new text document

  Scenario Outline: Create a table with column headers
    When I select the menu Table - Insert - Table
    Then the "Create Table" dialog pops up
    And I check on "Column Header" check box
    And I change Columns and Rows to "<columns>" 
    And I check on "Repeats at the top of each page"
    And I change the "The first (n) rows" to "<first_n_rows>"
    And I click OK button
    Then the "Create Table" dialog closes and the table is created "<creation_context>"
    And I input some string in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    And I undo/redo some times

  Examples:
    | columns | first_n_rows | creation_context            |
    | 5      | 2             | successfully in the section |
    | 5      | 2             | successfully in the frame   |

  Scenario: Create table without splitting
    When I select the menu Table - Insert - Table
    Then the "Create Table" dialog pops up
    And I check on "Column Header" check box
    And I change Columns and Rows to "5"
    And I check on "Don't split table"
    And I change the "The first (n) rows" to "2"
    And I click OK button
    Then the "Create Table" dialog closes and the table is created successfully
    And I input some string in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    And I undo/redo some times
    And I move the Table to the bottom of the page
    And I input more string in the third rows to let the page cannot contain it in the current page
    Then the entire page was moved to the next page successfully
    And I undo/redo some times
