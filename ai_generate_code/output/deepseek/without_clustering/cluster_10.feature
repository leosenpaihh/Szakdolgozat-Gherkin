# Cluster: 10
# AI: DEEPSEEK
# Tesztesetek száma: 5

# Source: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
Feature: Convert nested table to text

Scenario: Convert inner table to text and verify undo redo
Given a new text document is open
And a table is created with another table nested in a cell containing data
When the inner table is focused and the menu Table -> Convert -> Table to Text is selected
Then the Convert Table to Text dialog pops up
When an option for separating text is chosen and OK is clicked
Then the table is converted to text successfully
And undo and redo operations complete successfully

# Source: AOOTest-689_Convert_table_to_text.html
Feature: Convert table to text

Scenario: Convert a table to text and undo/redo
  Given a new text document is created
  And a table is created with some data input in it
  When the user selects menu Table -) Convert -) Table to Text
  Then the Convert Table to Text dialog pops up
  When the user chooses an option for separate text and clicks OK
  Then Table to Text is converted successfully
  When the user performs Undo/Redo
  Then the operation completes successfully

# Source: AOOTest-690_Convert_text_to_table.html
Feature: Convert text to table

Scenario: Convert text to table and undo/redo
  Given a new text document is created
  And some data is entered and separated by blank, tab, or comma
  And these data are selected
  When the menu Table - Convert - Text to Table is selected
  Then the Convert Text to Table dialog pops up
  When an option for separating text is chosen according to the input and OK is clicked
  Then the text is converted to a table successfully
  When undo/redo is performed
  Then the operation is successful

# Source: AOOTest-709_Convert_table_to_text_in_text_document.html
Feature: Convert table to text in text document

Scenario: Convert a table to text in a writer document
Given a new writer document is created
And a table is created and some data is input in it
When I select menu Table -) Convert -) Table to Text...
Then the Convert Table to Text dialog pops up
When I choose an option for separate text
And I click OK
Then the table is converted to text successfully

# Source: AOOTest-702_Nested_Table_-_Convert_text_to_table.html
Feature: Nested Table - Convert text to table

Scenario: Convert text to table in a nested table cell
Given New a Text Document
And Create a table, in a cell, input some data and separate them by blank or tab or ',', select these data
When Select menu Table -) Convert -) Text to Table
Then Convert Text to Table dialog pops up
When Choose an option for separate text according your input, OK
Then Convert Text to Table Successfully
When Undo/Redo
Then Successfully
And Manual
Then Importance:

