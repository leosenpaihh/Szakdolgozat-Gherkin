# Csoport: 75
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html

Feature: Automatic Fill Functionality

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify automatic fill works properly based on direction
    When I select some cells in <direction>
    Then the <direction> menu item should be disabled
    And I input data into some cells
    When I select a range that covers these cells
    Then the contents are input properly
    When I choose 'Edit -) Fill -) <Direction>'
    Then the selected range is properly filled
    And the original contents in those cells are overwritten
    When I repeat the steps multiple times with different contents and cell ranges
    Then the results should be the same
    When I undo several times and then redo several times
    Then the undo and redo should perform properly
    When I save and close the file
    When I re-open the file
    Then the filled contents should be saved properly

  Examples:
    | direction | Direction |
    | left      | Left      |
    | up        | Up        |
