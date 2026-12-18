# Csoport: 75
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html

Feature: Fill direction operations

  Scenario: Fill left with selected range in one column disables left menu item
    Given a new spreadsheet is created
    When some cells in one column are selected
    And the user chooses Edit - Fill
    Then the Left menu item should be disabled

  Scenario: Fill left copies contents of far right cells to the left
    Given a new spreadsheet is created
    And data and texts are input into some cells in one or several columns
    And a range covering these cells is selected
    When the user chooses Edit - Fill - Left
    Then the selected range is properly filled with contents of the far right cells copied to the left
    And original contents in those cells are overwritten

  Scenario: Fill left with different contents and cell ranges
    Given a new spreadsheet is created
    And data and texts are input into some cells in one or several columns
    And a range covering these cells is selected
    When the user chooses Edit - Fill - Left
    And steps 3 and 4 are repeated several times with different contents and different cell ranges
    Then the selected range is properly filled each time

  Scenario: Undo and redo after fill left
    Given a new spreadsheet is created
    And data and texts are input into some cells in one or several columns
    And a range covering these cells is selected
    And the user chooses Edit - Fill - Left
    When undo is performed several times
    And redo is performed several times
    Then undo and redo should perform properly

  Scenario: Save and reopen file after fill left
    Given a new spreadsheet is created
    And data and texts are input into some cells in one or several columns
    And a range covering these cells is selected
    And the user chooses Edit - Fill - Left
    When the file is saved and closed
    And the file is re-opened
    Then filled contents should be saved properly

  Scenario: Fill up with selected range in one row disables up menu item
    Given a new spreadsheet is created
    When some cells in one row are selected
    And the user chooses Edit - Fill
    Then the Up menu item should be disabled

  Scenario: Fill up copies contents of bottom most cells upward
    Given a new spreadsheet is created
    And data and texts are input into some cells in one row or several rows
    And a range covering these cells is selected
    When the user chooses Edit - Fill - Up
    Then the selected range is properly filled with contents of the bottom most cells copied upward
    And original contents in those cells are overwritten

  Scenario: Fill up with different contents and cell ranges
    Given a new spreadsheet is created
    And data and texts are input into some cells in one row or several rows
    And a range covering these cells is selected
    When the user chooses Edit - Fill - Up
    And steps 3 and 4 are repeated several times with different contents and different cell ranges
    Then the selected range is properly filled each time

  Scenario: Undo and redo after fill up
    Given a new spreadsheet is created
    And data and texts are input into some cells in one row or several rows
    And a range covering these cells is selected
    And the user chooses Edit - Fill - Up
    When undo is performed several times
    And redo is performed several times
    Then undo and redo should perform properly

  Scenario: Save and reopen file after fill up
    Given a new spreadsheet is created
    And data and texts are input into some cells in one row or several rows
    And a range covering these cells is selected
    And the user chooses Edit - Fill - Up
    When the file is saved and closed
    And the file is re-opened
    Then filled contents should be saved properly
