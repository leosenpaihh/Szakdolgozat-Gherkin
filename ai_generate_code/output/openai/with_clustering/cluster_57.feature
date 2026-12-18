# Cluster: 57
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Create Table in Document

  Background:
    Given a new text document

  Scenario Outline: Create a table with column header
    When I select menu Table->Insert->Table
    Then the "Create Table" dialog pops up
    And I check on "Column Header" checkbox
    And I change Columns and Rows to "<columns_rows>"
    And I check on "Repeats at the top of each page"
    And I change the "The first (n) rows" to <first_n_rows>
    And I click OK button
    Then the "Create Table" dialog is closed and the table was created in <context> successfully
    And I input some string in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    And I undo/redo some times
    And I <manual>

  Examples:
    | columns_rows | first_n_rows | context  | manual        |
    | 5            | 2            | section  | Importance:   |
    | 5            | 2            | frame    | Importance:   |

  Scenario: Create table without splitting
    When I select menu Table->Insert->Table
    Then the "Create Table" dialog pops up
    And I check on "Column Header" checkbox
    And I change Columns and Rows to "5"
    And I check on "Don't split table"
    And I change the "The first (n) rows" to 2
    And I click OK button
    Then the "Create Table" dialog is closed and the table was created successfully
    And I input some string in the first two rows
    Then the string's style is "Bold" and the alignment is "Center"
    And I undo/redo some times
    And I move the Table to the bottom of the page
    And I input more string in the third row to let the page cannot contain it in the current page
    Then the entire page was moved to the next page successfully
    And I undo/redo some times
    And I manual "Importance:"