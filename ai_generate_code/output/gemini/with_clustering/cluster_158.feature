# Cluster: 158
# AI: GEMINI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 158
# AI: GEMINI
# Tesztesetek száma: 1

# Source: AOOTest-752_font_size_in_Text_and_Cell_dialog_should_same_from_that_was_set_in_Text_dialog.html
Feature: Font size consistency in Text and Cell dialogs

Scenario: Font size persists correctly between Text and Cell dialogs
Given a new spreadsheet
When I focus on a cell and press F2 to enter edit mode
And I input some texts and select all
And I change the texts font size to 32 in the Text dialog
And I change the texts font size to 40 in the Text dialog
And I exit cell edit mode and keep focus on the cell
Then the font size in the Text dialog should be 32 and 40
And the font size in the Cell dialog should be 32 and 40

