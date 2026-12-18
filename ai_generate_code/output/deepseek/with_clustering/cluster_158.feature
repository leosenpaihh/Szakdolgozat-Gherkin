# Cluster: 158
# AI: DEEPSEEK
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 158
# AI: DEEPSEEK
# Tesztesetek száma: 1

# Source: AOOTest-752_font_size_in_Text_and_Cell_dialog_should_same_from_that_was_set_in_Text_dialog.html
Feature: Font size consistency between Text and Cell dialogs

Scenario: Verify font size in Text and Cell dialog matches that set in Text dialog
  Given New a spreadsheet
  When Focus on a cell then press 'F2' to enter edit mode
  And Input some texts and select all
  And Change texts font size, say to '32', '40', in Text dialog
  And Exit cell edit mode and keep focus on the cell
  Then Check font size in Text and Cell dialog
  And Font size is '32', '40', in Text dialog

