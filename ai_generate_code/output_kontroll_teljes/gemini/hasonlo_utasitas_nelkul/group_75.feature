# Csoport: 75
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html

Feature: Spreadsheet Fill Operations

  Background:
    Given a new spreadsheet is created

  Scenario: Verify fill direction left
    When I select some cells in one column
    Then the Edit - Fill - Left menu item should be disabled
    When I input data into a range of cells
    And I choose Edit - Fill - Left
    Then the selected range should be filled with the contents of the far right cells
    And the original contents should be overwritten
    When I repeat the process with different contents and ranges
    Then the contents should be filled properly
    When I perform undo and redo operations
    Then the operations should perform properly
    When I save and close the file
    And I re-open the file
    Then the filled contents should be saved properly

  Scenario: Verify fill direction up
    When I select some cells in one row
    Then the Edit - Fill - Up menu item should be disabled
    When I input data into a range of cells
    And I choose Edit - Fill - Up
    Then the selected range should be filled with the contents of the bottom most cells
    And the original contents should be overwritten
    When I repeat the process with different contents and ranges
    Then the contents should be filled properly
    When I perform undo and redo operations
    Then the operations should perform properly
    When I save and close the file
    And I re-open the file
    Then the filled contents should be saved properly
