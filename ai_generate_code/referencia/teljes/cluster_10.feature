# Cluster: 10
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 5

Feature: Cluster 10

# Source: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
    Scenario: AOOTest-701 Nested Table - Convert Table to Text
        Given New a Text Document
        When Create a table, create another table in a cell, and input some data in it
        When Focus the inner table, select menu Table-)Convert -)Table to Text
        Then Convert Table to Text dialog pops up
        When Choose an option for separate text, OK
        Then Convert Table to Text Successfully
        When Undo/Redo
        Then Successfully

# Source: AOOTest-689_Convert_table_to_text.html
    Scenario: AOOTest-689 Convert table to text
        Given New a Text Document ,create a table,and input some data in it
        When Select menu Table-)Convert -)Table to Text
        Then Convert Table to Text dialog pops up
        When Choose an option for separate text,OK
        Then Convert Table to Text Successfully
        When Undo/Redo
        Then Successfully

# Source: AOOTest-690_Convert_text_to_table.html
    Scenario: AOOTest-690 Convert text to table
        Given New a Text Document ,input some data and separate them by blank or tab or ,select these data
        When Select menu Table-)Convert -)Text to Table
        Then Convert Text to Table dialog pops up
        When Choose an option for separate text according your input, OK
        Then Convert Text to Table Successfully
        When Undo/Redo
        Then Successfully

# Source: AOOTest-709_Convert_table_to_text_in_text_document.html
    Scenario: AOOTest-709 Convert table to text in text document
        Given New a writer, create a table and input some data in it
        When Select menu Table-)Convert -)Table to Text...
        Then Convert Table to Text dialog pops up
        When Choose an option for separate text, OK
        Then Convert Table to Text Successfully

# Source: AOOTest-702_Nested_Table_-_Convert_text_to_table.html
    Scenario: AOOTest-702 Nested Table - Convert text to table
        Given New a Text Document
        When Create a table, in a cell, input some data and separate them by blank or tab or ',' ,select these data
        When Select menu Table-)Convert -)Text to Table
        Then Convert Text to Table dialog pops up
        When Choose an option for separate text according your input, OK
        Then Convert Text to Table Successfully
        When Undo/Redo
        Then Successfully
