# Cluster: 10
# AI: DEEPSEEK
# Tesztesetek száma: 5

Feature: Table and Text Conversion in Writer Documents

  Scenario: Convert a nested table to text
    Given a new text document is created
    And a table is created with another table inside a cell containing some data
    When the inner table is focused and Table - Convert - Table to Text is selected
    Then the Convert Table to Text dialog pops up
    When an option for separating text is chosen and OK is clicked
    Then the table is converted to text successfully
    And the operation can be undone and redone successfully

  Scenario: Convert a table to text
    Given a new text document is created
    And a table is created with some data in it
    When Table - Convert - Table to Text is selected
    Then the Convert Table to Text dialog pops up
    When an option for separating text is chosen and OK is clicked
    Then the table is converted to text successfully
    And the operation can be undone and redone successfully

  Scenario: Convert text to a table
    Given a new text document is created
    And some data is input and separated by blank, tab, or comma and selected
    When Table - Convert - Text to Table is selected
    Then the Convert Text to Table dialog pops up
    When an option for separating text matching the input is chosen and OK is clicked
    Then the text is converted to a table successfully
    And the operation can be undone and redone successfully

  Scenario: Convert a table to text in a text document
    Given a new writer document is created
    And a table is created with some data in it
    When Table - Convert - Table to Text is selected
    Then the Convert Table to Text dialog pops up
    When an option for separating text is chosen and OK is clicked
    Then the table is converted to text successfully

  Scenario: Convert text to a nested table
    Given a new text document is created
    And a table is created with data in a cell separated by blank, tab, or comma and selected
    When Table - Convert - Text to Table is selected
    Then the Convert Text to Table dialog pops up
    When an option for separating text matching the input is chosen and OK is clicked
    Then the text is converted to a table successfully
    And the operation can be undone and redone successfully