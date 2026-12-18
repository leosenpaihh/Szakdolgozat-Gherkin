# Csoport: 75
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html

Feature: Verify Automatic Fill Functionality

  Background:
    Given a new spreadsheet is created

  Scenario: Fill direction left
    When I select some cells in one column, then choose 'Edit -) Fill'
    Then the left menu item should be disabled
    And I input data, texts into some cells
    And I select a range that covers these cells
    Then the contents are input properly
    When I choose 'Edit -) Fill -) Left'
    Then the selected range is properly filled
    And the contents of the far right cells are copied into those to the left
    And the original contents in those cells are overwritten
    When I repeat the previous steps several times with different contents and different cell ranges
    Then the results should be identical
    When I undo several times, then redo several times
    Then the undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the filled contents should be saved properly

  Scenario: Fill direction up
    When I select some cells in one row, then choose 'Edit -) Fill'
    Then the up menu item should be disabled
    And I input data, texts into some cells
    And I select a range that covers these cells
    Then the contents are input properly
    When I choose 'Edit -) Fill -) Up'
    Then the selected range is properly filled
    And the contents of the bottom most cells are copied into those selected above
    And the original contents in those cells are overwritten
    When I repeat the previous steps several times with different contents and different cell ranges
    Then the results should be identical
    When I undo several times, then redo several times
    Then the undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then the filled contents should be saved properly
