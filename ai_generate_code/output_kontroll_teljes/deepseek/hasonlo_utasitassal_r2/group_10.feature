# Csoport: 10
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html

Feature: Table and Text Conversion

  Scenario: Convert nested table to text
    Given a new text document
    And a table with another table in a cell containing data
    When the inner table is focused
    And the menu Table -> Convert -> Table to Text is selected
    Then the Convert Table to Text dialog pops up
    When an option for separating text is chosen and OK is clicked
    Then the table is converted to text successfully
    And undo and redo succeed

  Scenario: Convert table to text
    Given a new text document
    And a table with data
    When the menu Table -> Convert -> Table to Text is selected
    Then the Convert Table to Text dialog pops up
    When an option for separating text is chosen and OK is clicked
    Then the table is converted to text successfully
    And undo and redo succeed

  Scenario: Convert text to table
    Given a new text document
    And data separated by blank, tab, or comma is selected
    When the menu Table -> Convert -> Text to Table is selected
    Then the Convert Text to Table dialog pops up
    When an option for separating text matching the input is chosen and OK is clicked
    Then the text is converted to a table successfully
    And undo and redo succeed

  Scenario: Convert table to text in a text document
    Given a new writer document
    And a table with data
    When the menu Table -> Convert -> Table to Text... is selected
    Then the Convert Table to Text dialog pops up
    When an option for separating text is chosen and OK is clicked
    Then the table is converted to text successfully

  Scenario: Convert nested table text to table
    Given a new text document
    And a table with a cell containing selected data separated by blank, tab, or comma
    When the menu Table -> Convert -> Text to Table is selected
    Then the Convert Text to Table dialog pops up
    When an option for separating text matching the input is chosen and OK is clicked
    Then the text is converted to a table successfully
    And undo and redo succeed
