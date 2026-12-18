# Cluster: 57
# AI: GEMINI
# Tesztesetek száma: 3

Feature: Table Creation with Column Headers and Formatting

Background:
  Given a new text document

Scenario Outline: Create table with specific settings in various contexts
  Given a new <Context> is created
  When I select menu "Table" then "Insert" then "Table"
  And I check "Column Header"
  And I set Columns and Rows to "5"
  And I set "The first (n) rows" to "2"
  And I check <Option>
  And I click OK
  Then the table is created in the <Context>
  And the first two rows are "Bold" and "Center" aligned
  And Undo/Redo functions correctly

  Examples:
    | Context | Option |
    | Section | "Repeats at the top of each page" |
    | Frame | "Repeats at the top of each page" |

Scenario: Create table with Don't split table option
  When I select menu "Table" then "Insert" then "Table"
  And I check "Column Header"
  And I set Columns and Rows to "5"
  And I check "Don't split table"
  And I set "The first (n) rows" to "2"
  And I click OK
  Then the table is created successfully
  And the first two rows are "Bold" and "Center" aligned
  And Undo/Redo functions correctly
  When I move the table to the bottom of the page
  And I add content to the third row to exceed the page length
  Then the entire table is moved to the next page
  And Undo/Redo functions correctly