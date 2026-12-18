# Cluster: 75
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-715_Extend_Fill_Direction_Left.html
Feature: Extend Fill Direction Left

Background:
Given a new spreadsheet is created

Scenario: Verify left fill menu item state for single column selection
Given I select a range of cells in one column
When I access the Edit menu
Then the Fill Left menu item should be disabled

Scenario Outline: Verify fill direction left functionality
Given I have input "<data>" into cells
When I select a range of cells covering these inputs
And I choose Edit, Fill, Left
Then the contents of the far right cells are copied to the left
And the original contents in those cells are overwritten

Examples:
| data |
| text |
| numbers |

Scenario: Verify undo and redo functionality for fill left
Given I have filled cells using the left direction
When I perform undo several times
Then the spreadsheet reverts to previous states
When I perform redo several times
Then the fill left actions are reapplied correctly

Scenario: Verify file persistence for filled contents
Given I have filled a range of cells using the left direction
When I save and close the file
And I re-open the file
Then the filled contents should be preserved properly

# Source: AOOTest-716_Extend_Fill_Direction_Up.html
Feature: Extend Fill Direction Up

  Scenario: Verify automatically fill works properly in upward direction
    Given a new spreadsheet is created
    When I select some cells in one row
    And I choose 'Edit - Fill'
    Then 'Up' menu item should be disabled

    When I input data into some cells
    And I select a range that covers these cells
    And I choose 'Edit - Fill - Up'
    Then the selected range is properly filled by copying contents of the bottom most cells to those selected above
    And the original contents in those cells are overwritten

    When I repeat the input and fill steps with different contents and ranges
    Then the fill operation should work properly

    When I perform undo several times
    And I perform redo several times
    Then undo and redo should perform properly

    When I save and close the file
    And I re-open the file
    Then the filled contents should be saved properly

