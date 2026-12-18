# Csoport: 10
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html

Feature: Convert between Tables and Text

Scenario: AOOTest-701 Nested Table - Convert Table to Text
Given a new Text Document
And a table containing another table with data
When I focus the inner table
And select menu Table - Convert - Table to Text
Then the Convert Table to Text dialog pops up
When I choose an option for separate text and click OK
Then the table is converted to text successfully
And Undo/Redo functions successfully

Scenario: AOOTest-689 Convert table to text
Given a new Text Document with a table containing data
When I select menu Table - Convert - Table to Text
Then the Convert Table to Text dialog pops up
When I choose an option for separate text and click OK
Then the table is converted to text successfully
And Undo/Redo functions successfully

Scenario: AOOTest-690 Convert text to table
Given a new Text Document with text data separated by blank, tab, or comma
When I select these data
And select menu Table - Convert - Text to Table
Then the Convert Text to Table dialog pops up
When I choose an option for separate text according to input and click OK
Then the text is converted to table successfully
And Undo/Redo functions successfully

Scenario: AOOTest-709 Convert table to text in text document
Given a new writer document with a table containing data
When I select menu Table - Convert - Table to Text
Then the Convert Table to Text dialog pops up
When I choose an option for separate text and click OK
Then the table is converted to text successfully

Scenario: AOOTest-702 Nested Table - Convert text to table
Given a new Text Document
And a table containing data in a cell separated by blank, tab, or comma
When I select the data
And select menu Table - Convert - Text to Table
Then the Convert Text to Table dialog pops up
When I choose an option for separate text according to input and click OK
Then the text is converted to table successfully
And Undo/Redo functions successfully
