# Cluster: 169
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-684_AutoFit_-_Row.html
Feature: AutoFit Row Height Adjustment

  Background:
    Given I have created a table and input data of varying string lengths

  Scenario: Adjusting row height using AutoFit
    When I change the row height using the menu Table -> AutoFit -> Optimal Row Height
    Then the row height should be adjusted to match the contents of the cell

  Scenario: Using Distribute Rows Equally
    Given I have changed the height of some rows and selected them
    When I select the menu Table -> AutoFit -> Distribute Rows Equally
    Then the height of the selected rows should be adjusted to match the height of the tallest row in the selection

  Scenario: Undoing and redoing changes
    When I perform an undo operation
    Then the changes should be reverted successfully

    When I perform a redo operation
    Then the changes should be reapplied successfully

  Scenario: Manual adjustment importance
    When I manually adjust the row heights
    Then the importance of manual adjustments should be acknowledged

# Source: AOOTest-682_AutoFit_-_Column.html
Feature: AutoFit Column Width in Table

  Background:
    Given a user has created a text document
    And a table with data is present in the document

  Scenario: Adjusting column width using AutoFit
    When the user selects the menu Table -> AutoFit -> Optimal Column Width
    Then the column width should be adjusted to match the contents of the cell

  Scenario: Undo and Redo column width adjustments
    When the user makes adjustments to the column width
    And the user performs an undo
    Then the changes should be successfully undone

  Scenario: Distributing columns evenly
    When the user changes some column widths
    And selects the menu Table -> AutoFit -> Distribute Columns Evenly
    Then the width of the selected columns should match the width of the widest column in the selection
    And the total width of the table should not exceed the width of the page

  Scenario: Manual column width adjustment importance
    Given the user is aware of the importance of manual adjustments
    When the user decides to make a manual adjustment
    Then the importance of manual adjustments should be noted

