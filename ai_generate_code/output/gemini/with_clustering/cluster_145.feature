# Cluster: 145
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 145
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-800_CopyPaste_table.html
Feature: Copy and Paste Table Functionality

  Background:
    Given a document is created successfully

  Scenario: Copy and Paste table with properties and undo/redo operations
    Given a default table is created via 'Table' -> 'Insert'
    When I input characters into each cell
    And I select the table and press 'Ctrl+C'
    And I press 'Enter' key and press 'Ctrl+V' to paste
    Then the table is pasted correctly
    And I perform 'Undo' then 'Redo'
    Then the undo and redo operations are successful
    And I create a new text document and press 'Ctrl+V' to paste the table
    Then the table is pasted correctly in the new document
    When I select the pasted table and open 'Table Format' from the context menu
    And I modify settings in the tabs and click 'OK'
    Then table properties are updated
    When I select the table and press 'Ctrl+C'
    And I press 'Enter' key and press 'Ctrl+V'
    Then the table is pasted with all properties preserved
    And I perform 'Undo' until no further undo is possible
    And I perform 'Redo' until no further redo is possible
    When I create a text document and press 'Ctrl+V'
    Then the frame is pasted with original properties
    And I perform 'Undo' then 'Redo'
    Then the undo and redo operations for the frame are successful
    When I press 'Enter' and select 'Table' -> 'Create Table'
    And I set 'Columns' = '10' and 'Rows' = '10'
    Then a table with heading is created correctly
    And I repeat the previous copy, paste, and formatting steps
    And I save and close all documents
    Then the documents are saved and closed successfully
    When I reopen all documents
    Then all documents are loaded correctly with all modifications preserved

