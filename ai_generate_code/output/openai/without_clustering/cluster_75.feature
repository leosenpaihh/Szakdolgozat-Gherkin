# Cluster: 75
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-715_Extend_Fill_Direction_Left.html
Feature: Automatically fill works properly - fill direction - left

  Background:
    Given a new spreadsheet is created

  Scenario: Fill direction left with selected cells
    When select some cells in one column, then choose 'Edit -) Fill'
    Then left menu item should be disabled

    When input data, texts into some cells (in one column, or several columns), then select a range that covers these cells
    Then contents are input properly

    When choose 'Edit -) Fill -) Left'
    Then selected range is properly filled - contents of the far right cells are copied into those to the left, original contents in those cells are overwritten

    When repeat steps 3 and 4 several times, try different contents and different cell ranges
    Then ditto

    When undo several times, then redo several times
    Then undo and redo should perform properly

    When save and close file
    And re-open the file
    Then filled contents should be saved properly

# Source: AOOTest-716_Extend_Fill_Direction_Up.html
Feature: Automatically Fill Works Properly - Fill Direction - Up

  Background:
    Given a new spreadsheet is created

  Scenario: Fill direction up in selected cells
    When I select some cells in one row, then choose 'Edit -> Fill'
    Then the Up menu item should be disabled

    When I input data, texts into some cells (in one row, or several rows), then select a range that covers these cells
    Then the contents are input properly

    When I choose 'Edit -> Fill -> Up'
    Then the selected range is properly filled - contents of the bottom most cells are copied into those selected above, original contents in those cells are overwritten

    When I repeat the previous steps several times with different contents and different cell ranges
    Then the same results should occur

    When I undo several times, then redo several times
    Then undo and redo should perform properly

    When I save and close the file
    And I re-open the file
    Then the filled contents should be saved properly

