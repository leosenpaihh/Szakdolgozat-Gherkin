# Cluster: 2
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 2
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-719_Extend_Text__Cell_Properties_Alignment_Indent.html
Feature: Text cell properties alignment indent

Scenario: Verify indent is enabled only when horizontal alignment is Left and applied properly
  Given a new spreadsheet is created
  When texts are input into a cell and the cell is selected
  And the Text and Cell Properties dialog is opened and the Alignment tab page is active
  Then indent is disabled if horizontal alignment is not Left
  When horizontal alignment is set as Left
  Then indent is enabled
  When the indent value is changed and the OK button is clicked
  Then alignment and indent should be applied properly
  When steps 3 and 5 are repeated several times with different indent values
  Then alignment and indent should be applied properly each time
  When a cell range covering the cell from step 2 is selected
  Then the cells are selected
  And indent is disabled in the Text and Cell Properties dialog since horizontal alignment is blank
  When horizontal alignment is set as Left
  Then indent is enabled
  When the indent value is changed and the OK button is clicked
  Then alignment and indent should be properly applied to all cells in the selected range
  When undo is performed several times and then redo several times
  Then undo and redo should perform properly
  When the file is saved and closed
  And the file is reopened and checked
  Then applied indents should be saved properly

