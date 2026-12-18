# Cluster: 82
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Text Cell Properties Alignment

Scenario: Shrink to fit cell size
  Given a new spreadsheet is created
  When the user inputs many texts into a cell so that texts cannot display completely in one cell and selects the cell
  And the user enters the Format Cells dialog and activates the Alignment tab page
  And the user clicks on Shrink to fit cell size several times
  Then the state of Shrink to fit cell size changes between Checked and Unchecked
  When the user checks Shrink to fit cell size and clicks OK
  Then texts in the selected cell display properly
  When the user selects a cell range which covers the cell mentioned above
  And the user checks Shrink to fit cell size in the Text and Cell Properties dialog
  Then the state of Shrink to fit cell size is Don't care if there are more than one states in selected cells
  When the user clicks on Shrink to fit cell size several times
  Then the state of Shrink to fit cell size changes among Checked, Unchecked and Don't care
  When the user sets Shrink to fit cell size as Don't care and clicks OK
  Then cells in the selected range should keep their original state respectively
  When the user selects the cell range and sets Shrink to fit cell size as Unchecked and clicks OK
  Then none cell in the selected range is shrank
  When the user selects the cell range and sets Shrink to fit cell size as Checked and clicks OK
  Then all cells in the selected range are shrank
  When the user undoes several times and redoes several times
  Then undo and redo should perform properly
  When the user saves and closes the file and re-opens the file
  Then shrank states should be saved properly

Scenario: Asian layout mode
  Given a new spreadsheet is created
  And the user checks on Show UI elements for East Asian writings in Tools Options Language Settings Languages
  When the user inputs some contents into some cells and selects the cells
  And the user enters the Format Cells dialog and activates the Alignment tab page
  And the user clicks on Vertically stacked several times
  Then the state of Vertically stacked changes between Checked and Unchecked and Text degrees and Reference edge are disabled when Vertically stacked is checked
  When the user checks on Vertically stacked and clicks OK
  Then texts in the selected cells should be vertically stacked
  When the user selects some cells mentioned above and enters the Text and Cell Properties dialog and activates the Alignment tab page
  And the user clicks on Asian layout mode several times
  Then the state of Asian layout mode changes between Checked and Unchecked
  When the user checks on Asian layout mode and clicks OK
  Then texts in the selected cells should display properly
  When the user selects all cells mentioned above
  And the user checks Asian layout mode in the Format Cells dialog
  Then the state of Asian layout mode is Don't care if there are more than one states in selected cells
  When the user clicks on Asian layout mode several times
  Then the state of Asian layout mode changes among Checked, Unchecked and Don't care
  When the user sets Asian layout mode as Don't care and clicks OK
  Then cells in the selected range should keep their original state respectively
  When the user selects the cell range and sets Vertically stacked as Unchecked and clicks OK
  Then none cell in the selected range is in Asian layout mode
  When the user selects the cell range and sets Vertically stacked as Checked and clicks OK
  Then all cells in the selected range are in Asian layout mode
  When the user undoes several times and redoes several times
  Then undo and redo should perform properly
  When the user saves and closes the file and re-opens the file
  Then Vertically stacked states should be saved properly