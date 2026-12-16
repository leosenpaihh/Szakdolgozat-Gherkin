# Cluster: 10
# AI: OPENAI
# Tesztesetek száma: 5

# Source: AOOTest-701_Nested_Table_-_Convert_Table_to_Text.html
Feature: Convert Nested Table to Text

  Background:
    Given a text document is open

  Scenario: Converting a nested table to text
    When the user creates a table within a cell of another table
    And the user inputs some data into the inner table
    And the user focuses on the inner table
    And the user selects the menu Table -> Convert -> Table to Text
    Then the Convert Table to Text dialog should pop up
    When the user chooses an option for separating the text and clicks OK
    Then the table should be converted to text successfully
    When the user performs undo/redo actions
    Then the actions should be performed successfully
    And the user can access the manual for importance

# Source: AOOTest-689_Convert_table_to_text.html
Feature: Convert table to text in a text document

  Background:
    Given a text document with a table containing data

  Scenario: Convert table to text successfully
    When I select the menu "Table" and then "Convert" and then "Table to Text"
    Then the "Convert Table to Text" dialog should pop up
    When I choose an option for separating text and click "OK"
    Then the table should be converted to text successfully
    When I perform an undo operation
    Then the conversion should be undone successfully
    When I perform a redo operation
    Then the conversion should be redone successfully

  Scenario: Verify manual importance
    Given the manual is available
    Then the importance section should be present

# Source: AOOTest-690_Convert_text_to_table.html
Feature: Convert text to table

  Background:
    Given I have a text document with data separated by blanks or tabs

  Scenario: Convert text to table successfully
    When I select the menu "Table -> Convert -> Text to Table"
    Then the "Convert Text to Table" dialog pops up
    When I choose an option to separate text according to my input and click OK
    Then the text is converted to a table successfully
    And I can undo the conversion
    Then the conversion is reversed
    And I can redo the conversion
    Then the conversion is restored
    When I access the manual
    Then I see the importance of the operation

# Source: AOOTest-709_Convert_table_to_text_in_text_document.html
Feature: Convert table to text in text document

  Background:
    Given a new writer
    And a table with data in it

  Scenario: Convert table to text
    When I select the menu Table -> Convert -> Table to Text
    Then the Convert Table to Text dialog pops up
    And I choose an option for separate text
    And I click OK
    Then the table is converted to text successfully
    And the importance is marked as manual

# Source: AOOTest-702_Nested_Table_-_Convert_text_to_table.html
Feature: Convert text to table functionality

  Background:
    Given a text document with data separated by blank or tab or ','

  Scenario: Convert text to table
    When I create a table and input some data
    And I select the menu "Table -> Convert -> Text to Table"
    Then the "Convert Text to Table" dialog should pop up
    When I choose an option to separate text according to my input
    And I click OK
    Then the text should be converted to a table successfully
    When I perform an undo operation
    Then the action should be successful
    When I perform a redo operation
    Then the action should be successful
    And I check the manual
    Then I see its importance

