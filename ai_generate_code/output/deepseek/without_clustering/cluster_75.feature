# Cluster: 75
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-715_Extend_Fill_Direction_Left.html
Feature: Fill Direction Left

  Scenario: Verify that automatically fill works properly with fill direction left
    Given a new spreadsheet is created
    When the user selects some cells in one column
    And the user chooses Edit - Fill
    Then the Left menu item should be disabled
    When the user inputs data and texts into some cells in one column or several columns
    And the user selects a range that covers these cells
    Then the contents are input properly
    When the user chooses Edit - Fill - Left
    Then the selected range is properly filled with the contents of the far right cells copied into those to the left
    And the original contents in those cells are overwritten
    When the user repeats the fill left operation several times with different contents and different cell ranges
    Then the selected range is properly filled each time
    When the user undoes several times and then redoes several times
    Then undo and redo should perform properly
    When the user saves and closes the file
    And the user re-opens the file
    Then the filled contents should be saved properly

# Source: AOOTest-716_Extend_Fill_Direction_Up.html
Feature: Fill Direction Up

Scenario: Verify automatic fill up functionality
Given a new spreadsheet is created
When some cells in one row are selected and Edit - Fill is chosen
Then the Up menu item should be disabled
When data and texts are input into some cells in one row or several rows and a range covering these cells is selected
Then the contents are input properly
When Edit - Fill - Up is chosen
Then the selected range is properly filled with contents of the bottom most cells copied into those selected above and original contents in those cells are overwritten
When steps 3 and 4 are repeated several times with different contents and different cell ranges
Then the same results should be observed
When undo is performed several times and then redo is performed several times
Then undo and redo should perform properly
When the file is saved and closed
And the file is re-opened
Then the filled contents should be saved properly

