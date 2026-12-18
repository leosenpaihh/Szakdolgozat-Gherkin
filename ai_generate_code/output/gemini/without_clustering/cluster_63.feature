# Cluster: 63
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-714_Extend_Cell_Delete_Contents_Selection_Formula.html
Feature: Extend Cell Delete Contents Selection Formula

  Scenario: Verify that Delete Contents works properly by deleting only formulas
    Given a new spreadsheet is created
    When I input normal text, numbers, dates, times, and formulas into cells
    And I create cell comments for some of those cells
    And I change text and cell properties for some of those cells
    And I insert objects such as drawing objects, graphics, or charts into the sheet
    And I select a range that covers input data and inserted objects
    And I choose to delete contents of the selected cells
    Then the Delete Contents dialog should open
    When I select 'Formula' and deselect other options
    And I click the OK button
    Then only formulas in the selected range should be deleted
    And other contents should be kept
    And contents and objects out of the selected range should not be impacted
    When I undo the action
    Then the spreadsheet should revert to the previous state
    When I redo the action
    Then the spreadsheet should return to the post-deletion state

# Source: AOOTest-713_Extend_Cell_Delete_Contents_Delete_directly_Normal_contents_only.html
Feature: Delete Contents

  Scenario: Delete normal contents while preserving comments and properties
    Given a new spreadsheet is created
    When I input normal texts, numbers, date, time, Boolean values, and fractions into cells
    And I create cell comments for some of those cells
    And I change text and cell properties for some of those cells
    And I select all those cells
    And I delete the contents of the selected cells
    Then the contents in the selected cells should be deleted
    And the cell comments should be kept
    And the cell properties should be kept
    And undo and redo should perform properly

