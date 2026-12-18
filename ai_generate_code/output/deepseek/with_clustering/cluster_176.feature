# Cluster: 176
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Text and Cell Properties Effects

  Scenario: Apply and verify overline color
    Given a new spreadsheet is created
    When texts are input into a cell and the cell is selected
    And the Format Cells dialog is opened and the Font Effects tab page is activated
    Then overline color is disabled when overlining is '(Without)' or blank
    When an option is selected from the overlining list
    Then overline color is enabled and 'Automatic' is selected by default
    When a color is selected from the overline color list and OK is clicked
    Then the preview updates and the overline color is applied properly
    When steps 3 and 5 are repeated several times with different overline colors
    Then the same results are observed
    When a cell range covering the cell is selected
    And overline color is checked in the Text and Cell Properties dialog
    Then overline color is disabled when overlining is '(Without)' or blank
    When an option is selected from the overlining list
    Then overline color is enabled and 'Automatic' is selected by default
    When a color is selected from the overline color list and OK is clicked
    Then the preview updates and the overline color is applied properly
    When undo is performed several times and redo several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then the applied overline colors are saved properly

  Scenario: Apply and verify individual words effect
    Given a new spreadsheet is created
    When some words are input into a cell and the cell is selected
    And the Format Cells dialog is opened and the Effects tab page is activated
    Then the Individual words checkbox is enabled when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise it is disabled
    When an option is selected from the overlining/strikethrough/underlining list, Individual words is checked, and OK is clicked
    Then the preview updates and Overline/Strikethrough/Underline is applied properly with individual words on
    When steps 3 and 4 are repeated several times with different overline/strikethrough/underline options
    Then the same results are observed
    When a cell range covering the cell is selected
    And the Text and Cell Properties dialog is checked
    Then the Individual words checkbox is enabled when any of Overlining, Strikethrough and Underlining is not blank nor '(Without)', otherwise it is disabled
    When an option is selected from the overlining/strikethrough/underlining list, Individual words is checked, and OK is clicked
    Then the preview updates and Overline/Strikethrough/Underline is applied properly to all selected cells with individual words on
    When undo is performed several times and redo several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then the applied overline/strikethrough/underline with individual words on is saved properly