# Csoport: 75
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-715_Extend_Fill_Direction_Left.html
# Teszt: AOOTest-716_Extend_Fill_Direction_Up.html

Feature: Fill Direction Left and Up

Scenario: Verify Fill Left fills selected range with far right cell contents
Given a new spreadsheet is created
When the user selects some cells in one column and chooses Edit - Fill
Then the Left menu item should be disabled
When the user inputs data and texts into cells in one or several columns
And selects a range covering these cells
Then the contents are input properly
When the user chooses Edit - Fill - Left
Then the selected range is properly filled with the contents of the far right cells copied into those to the left and original contents overwritten
When the user repeats the input and fill steps several times with different contents and cell ranges
Then the fill results should be consistent
When the user undoes several times and redoes several times
Then undo and redo should perform properly
When the user saves and closes the file
And re-opens the file
Then the filled contents should be saved properly

Scenario: Verify Fill Up fills selected range with bottom most cell contents
Given a new spreadsheet is created
When the user selects some cells in one row and chooses Edit - Fill
Then the Up menu item should be disabled
When the user inputs data and texts into cells in one or several rows
And selects a range covering these cells
Then the contents are input properly
When the user chooses Edit - Fill - Up
Then the selected range is properly filled with the contents of the bottom most cells copied into those above and original contents overwritten
When the user repeats the input and fill steps several times with different contents and cell ranges
Then the fill results should be consistent
When the user undoes several times and redoes several times
Then undo and redo should perform properly
When the user saves and closes the file
And re-opens the file
Then the filled contents should be saved properly
