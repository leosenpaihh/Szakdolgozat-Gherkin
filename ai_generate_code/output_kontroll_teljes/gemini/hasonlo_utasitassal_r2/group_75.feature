# Csoport: 75
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html

Feature: Spreadsheet Fill Direction Functionality

Background:
Given a new spreadsheet is created

Scenario Outline: Verify fill direction functionality
Given data is input into cells within a range
When I select a range covering these cells
And I choose "Edit -> Fill -> <direction>"
Then the selected range is filled by copying contents from the <source> cells
And the original contents in those cells are overwritten
And repeating the process with different contents works correctly
And undo and redo operations perform properly
And saved and re-opened files retain the filled contents

Examples:
| direction | source |
| Left      | far right |
| Up        | bottom most |

Scenario Outline: Verify fill menu item is disabled for insufficient selection
When I select cells in one <dimension>
And I choose "Edit -> Fill"
Then the "<direction>" menu item should be disabled

Examples:
| dimension | direction |
| column    | Left      |
| row       | Up        |
