# Csoport: 10
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html

Feature: Table and Text Conversion

  Scenario: AOOTest-701 Nested Table - Convert Table to Text
    Given a new Text Document is created
    And a table is created with another table in a cell and some data is input in it
    When the inner table is focused and the menu Table -> Convert -> Table to Text is selected
    Then the Convert Table to Text dialog pops up
    When an option for separate text is chosen and OK is clicked
    Then the table is converted to text successfully
    When Undo/Redo is performed
    Then it is successful

  Scenario: AOOTest-689 Convert table to text
    Given a new Text Document is created with a table and some data is input in it
    When the menu Table -> Convert -> Table to Text is selected
    Then the Convert Table to Text dialog pops up
    When an option for separate text is chosen and OK is clicked
    Then the table is converted to text successfully
    When Undo/Redo is performed
    Then it is successful

  Scenario: AOOTest-690 Convert text to table
    Given a new Text Document is created with some data separated by blank, tab, or comma and these data are selected
    When the menu Table -> Convert -> Text to Table is selected
    Then the Convert Text to Table dialog pops up
    When an option for separate text is chosen according to the input and OK is clicked
    Then the text is converted to a table successfully
    When Undo/Redo is performed
    Then it is successful

  Scenario: AOOTest-709 Convert table to text in text document
    Given a new writer document is created with a table and some data is input in it
    When the menu Table -> Convert -> Table to Text... is selected
    Then the Convert Table to Text dialog pops up
    When an option for separate text is chosen and OK is clicked
    Then the table is converted to text successfully

  Scenario: AOOTest-702 Nested Table - Convert text to table
    Given a new Text Document is created
    And a table is created with some data in a cell separated by blank, tab, or comma and these data are selected
    When the menu Table -> Convert -> Text to Table is selected
    Then the Convert Text to Table dialog pops up
    When an option for separate text is chosen according to the input and OK is clicked
    Then the text is converted to a table successfully
    When Undo/Redo is performed
    Then it is successful
