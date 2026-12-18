# Csoport: 10
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-690_Convert_text_to_table.html
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-702_Nested_Table_-_Convert_text_to_table.html

Feature: Convert Table to Text and Text to Table

  Background: 
    Given a new text document

  Scenario: Converting nested table to text
    When I create a table, create another table in a cell, and input some data in it
    And I focus the inner table, select menu Table->Convert->Table to Text
    Then the Convert Table to Text dialog pops up
    When I choose an option for separate text and click OK
    Then the table is converted to text successfully
    And I perform undo/redo
    Then it is done successfully
    And I refer to the manual for importance

  Scenario: Converting table to text
    When I create a table and input some data in it
    And I select menu Table->Convert->Table to Text
    Then the Convert Table to Text dialog pops up
    When I choose an option for separate text and click OK
    Then the table is converted to text successfully
    And I perform undo/redo
    Then it is done successfully
    And I refer to the manual for importance

  Scenario: Converting text to table
    When I input some data and separate them by blank, tab, or comma, and select these data
    And I select menu Table->Convert->Text to Table
    Then the Convert Text to Table dialog pops up
    When I choose an option for separate text according to my input and click OK
    Then the text is converted to table successfully
    And I perform undo/redo
    Then it is done successfully
    And I refer to the manual for importance

  Scenario: Converting table to text in a text document
    When I create a writer document, create a table, and input some data in it
    And I select menu Table->Convert->Table to Text...
    Then the Convert Table to Text dialog pops up
    When I choose an option for separate text and click OK
    Then the table is converted to text successfully
    And I refer to the manual for importance

  Scenario: Converting nested text to table
    When I create a table, in a cell, input some data and separate them by blank, tab, or comma, and select these data
    And I select menu Table->Convert->Text to Table
    Then the Convert Text to Table dialog pops up
    When I choose an option for separate text according to my input and click OK
    Then the text is converted to table successfully
    And I perform undo/redo
    Then it is done successfully
    And I refer to the manual for importance
