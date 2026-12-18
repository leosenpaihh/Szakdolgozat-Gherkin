# Cluster: 158
# AI: OPENAI
# Tesztesetek száma: 1
# Note: Single test case - clustering not possible

# Cluster: 158
# AI: OPENAI
# Tesztesetek száma: 1

# Source: AOOTest-752_font_size_in_Text_and_Cell_dialog_should_same_from_that_was_set_in_Text_dialog.html
Feature: Font Size Consistency in Text and Cell Dialogs

  Background:
    Given a new spreadsheet is created
  
  Scenario: Font size in Text and Cell dialog should match
    When focus is on a cell and 'F2' is pressed to enter edit mode
    And some text is input and all text is selected
    And the font size is changed to '32' in the Text dialog
    And the font size is changed to '40' in the Text dialog
    And cell edit mode is exited while keeping focus on the cell
    Then the font size in Text dialog should be '32'
    And the font size in Cell dialog should be '40'

