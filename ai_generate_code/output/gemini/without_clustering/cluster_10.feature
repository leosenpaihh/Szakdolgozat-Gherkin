# Cluster: 10
# AI: GEMINI
# Tesztesetek száma: 5

# Source: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
Feature: Nested Table - Convert Table to Text

  Scenario: Convert nested table to text
    Given a new text document is opened
    And a table is created
    And another table is created inside a cell of the first table
    And some data is input in the inner table
    When the inner table is focused
    And the user selects menu Table - Convert - Table to Text
    Then the Convert Table to Text dialog pops up
    When the user chooses an option for separate text and clicks OK
    Then the table is converted to text successfully
    When the user performs Undo and Redo operations
    Then the operations are performed successfully

# Source: AOOTest-689_Convert_table_to_text.html
Feature: Convert table to text

  Scenario: Convert table to text in a document
    Given a new text document
    And a table with data is created
    When I select menu Table - Convert - Table to Text
    Then the Convert Table to Text dialog pops up
    When I choose an option for separate text and click OK
    Then the table is converted to text successfully
    When I perform Undo and Redo operations
    Then the operations are performed successfully

# Source: AOOTest-690_Convert_text_to_table.html
Feature: Convert text to table

  Scenario: Convert text to table from a text document
    Given a new text document with input data separated by blank, tab, or comma
    When the user selects the text
    And the user selects Table, Convert, Text to Table from the menu
    Then the Convert Text to Table dialog should pop up
    When the user chooses the appropriate separator option and clicks OK
    Then the text should be successfully converted to a table
    When the user performs an Undo action
    Then the action should be undone successfully
    And the user performs a Redo action
    Then the action should be redone successfully

# Source: AOOTest-709_Convert_table_to_text_in_text_document.html
Feature: Convert table to text in text document

  Scenario: Convert table to text successfully
    Given a new writer document with a table containing data
    When I select the menu item Table then Convert then Table to Text
    And the Convert Table to Text dialog pops up
    And I choose an option for separate text and click OK
    Then the table is converted to text successfully

# Source: AOOTest-702_Nested_Table_-_Convert_text_to_table.html
Feature: Nested Table - Convert text to table

  Scenario: Convert text to table inside a cell
    Given a new text document is opened
    And a table is created
    And some data is input into a cell separated by blank space, tab, or comma
    And the data in the cell is selected
    When the user selects the menu Table -> Convert -> Text to Table
    Then the Convert Text to Table dialog pops up
    When the user chooses the option corresponding to the input separator and clicks OK
    Then the text is converted to a table successfully
    And the action can be undone and redone successfully

