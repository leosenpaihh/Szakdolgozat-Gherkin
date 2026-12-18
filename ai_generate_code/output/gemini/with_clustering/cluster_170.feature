# Cluster: 170
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 170
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-801_Edit_table_Columns.html
Feature: Edit table columns in Apache OpenOffice

  Background:
    Given Apache OpenOffice is launched
    And a new text document is created

  Scenario: Adjust and undo/redo table columns
    Given a table is inserted into the document
    When I change the table alignment to left via the Table Properties dialog
    Then the alignment change is successful
    When I adjust the column widths multiple times via the Table Properties dialog
    Then the adjustments are successful
    And I undo the changes randomly
    Then the undo works normally
    And I redo the changes randomly
    Then the redo works normally
    When I adjust the column widths multiple times by dragging the table border
    Then the adjustments are successful
    And I undo the changes randomly
    Then the undo works normally
    And I redo the changes randomly
    Then the redo works normally
    And I close the document

