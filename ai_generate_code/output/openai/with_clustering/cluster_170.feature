# Cluster: 170
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 170
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-801_Edit_table_Columns.html
Feature: Edit Table Columns

  Background:
    Given the application is launched
    And a new text document is created

  Scenario: Editing table columns in a document
    When I insert a table
    Then the table should be inserted

    When I change table alignment to left using 'Table Properties)Table' dialog
    Then the change should be successful

    When I adjust column widths multiple times using 'Table Properties)Columns' dialog
    Then the change should be successful

    When I undo the last action
    Then the undo operation should work normally

    When I redo the last action
    Then the redo operation should work normally

    When I adjust column widths multiple times by dragging the table border
    Then the change should be successful

    When I undo the last action
    Then the undo operation should work normally

    When I redo the last action
    Then the redo operation should work normally

    When I close the document
    Then the document should close successfully

