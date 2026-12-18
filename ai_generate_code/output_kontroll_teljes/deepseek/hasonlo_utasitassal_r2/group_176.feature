# Csoport: 176
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-279_Extend_Text__Cell_Properties_Effects_Overline_color.html
# Teszt: AOOTest-278_Extend_Text__Cell_Properties_Effects_Individual_words.html

Feature: Text and Cell Properties Effects

  Scenario: Apply and modify overline color for text in a cell
    Given a new spreadsheet is created
    When text is input into a cell and the cell is selected
    And the Format Cells dialog is opened on the Font Effects tab
    Then overline color is disabled when overlining is "(Without)" or blank
    When an option is selected from the overlining list
    Then overline color is enabled and "Automatic" is selected by default
    When a color is selected from the overline color list and OK is clicked
    Then the preview updates and the overline color is applied properly
    When steps 3 and 5 are repeated several times with different overline colors
    Then the overline color is applied properly each time
    When a cell range covering the cell is selected
    Then the cells are selected
    And overline color is disabled when overlining is "(Without)" or blank in the Text and Cell Properties dialog
    When an option is selected from the overlining list
    Then overline color is enabled and "Automatic" is selected by default
    When a color is selected from the overline color list and OK is clicked
    Then the preview updates and the overline color is applied properly
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then the applied overline colors are saved properly

  Scenario: Apply and modify individual words effect for text in a cell
    Given a new spreadsheet is created
    When some words are input into a cell and the cell is selected
    And the Format Cells dialog is opened on the Effects tab
    Then the Individual words checkbox is enabled when any of Overlining, Strikethrough, and Underlining is not blank nor "(Without)", otherwise it is disabled
    When an option is selected from the overlining, strikethrough, or underlining list
    And the Individual words checkbox is checked and OK is clicked
    Then the preview updates and the effect is applied with individual words on
    When steps 3 and 4 are repeated several times with different options
    Then the effect is applied with individual words on each time
    When a cell range covering the cell is selected
    Then the cells are selected
    And the Individual words checkbox is enabled when any of Overlining, Strikethrough, and Underlining is not blank nor "(Without)", otherwise it is disabled in the Text and Cell Properties dialog
    When an option is selected from the overlining, strikethrough, or underlining list
    And the Individual words checkbox is checked and OK is clicked
    Then the preview updates and the effect is applied to all selected cells with individual words on
    When undo and redo are performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then the applied effects with individual words on are saved properly
