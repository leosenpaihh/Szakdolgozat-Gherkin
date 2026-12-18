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

  Scenario: Convert nested table to text
    Given create a table, create another table in a cell, and input some data in it
    When I focus the inner table and select menu Table -) Convert -) Table to Text
    Then the Convert Table to Text dialog pops up
    When I choose an option for separate text and click OK
    Then the table is converted to text successfully
    And I can undo/redo
    And I check the manual importance

  Scenario: Convert table to text
    Given create a table and input some data in it
    When I select menu Table -) Convert -) Table to Text
    Then the Convert Table to Text dialog pops up
    When I choose an option for separate text and click OK
    Then the table is converted to text successfully
    And I can undo/redo
    And I check the manual importance

  Scenario: Convert text to table
    Given input some data and separate them by blank or tab or ', select these data
    When I select menu Table -) Convert -) Text to Table
    Then the Convert Text to Table dialog pops up
    When I choose an option for separate text according to my input and click OK
    Then the text is converted to table successfully
    And I can undo/redo
    And I check the manual importance

  Scenario: Convert table to text in text document
    Given create a table and input some data in it
    When I select menu Table -) Convert -) Table to Text...
    Then the Convert Table to Text dialog pops up
    When I choose an option for separate text and click OK
    Then the table is converted to text successfully
    And I check the manual importance

  Scenario: Convert nested text to table
    Given create a table in a cell, input some data and separate them by blank or tab or ',' , select these data
    When I select menu Table -) Convert -) Text to Table
    Then the Convert Text to Table dialog pops up
    When I choose an option for separate text according to my input and click OK
    Then the text is converted to table successfully
    And I can undo/redo
    And I check the manual importance
