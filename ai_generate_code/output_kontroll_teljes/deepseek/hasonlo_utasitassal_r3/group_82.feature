# Csoport: 82
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html

Feature: Text and Cell Properties Alignment Settings

  Scenario: Shrink to fit cell size property can be applied and modified properly
    Given a new spreadsheet is created
    When many texts are input into a cell so that texts cannot display completely in one cell and the cell is selected
    And the Format Cells dialog is opened and the Alignment tab page is activated
    And Shrink to fit cell size is clicked several times
    Then the state of Shrink to fit cell size changes between Checked and Unchecked
    When Shrink to fit cell size is checked and OK is clicked
    Then texts in the selected cell display properly
    When a cell range covering the cell is selected
    And Shrink to fit cell size is checked in the Text and Cell Properties dialog
    Then the state of Shrink to fit cell size is Don't care if there are more than one states in selected cells
    When Shrink to fit cell size is clicked several times
    Then the state of Shrink to fit cell size changes among Checked, Unchecked and Don't care
    When Shrink to fit cell size is set as Don't care and OK is clicked
    Then cells in the selected range keep their original state respectively
    When the selection and dialog steps are repeated and Shrink to fit cell size is set as Unchecked and OK is clicked
    Then none of the cells in the selected range is shrank
    When the selection and dialog steps are repeated and Shrink to fit cell size is set as Checked and OK is clicked
    Then all cells in the selected range are shrank
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then shrank states are saved properly

  Scenario: Asian layout mode property can be applied and modified properly
    Given a new spreadsheet is created
    And Show UI elements for East Asian writings is checked in Tools Options Language Settings Languages
    When some contents are input into some cells and the cells are selected
    And the Format Cells dialog is opened and the Alignment tab page is activated
    And Vertically stacked is clicked several times
    Then the state of Vertically stacked changes between Checked and Unchecked and Text degrees and Reference edge are disabled when Vertically stacked is checked
    When Vertically stacked is checked and OK is clicked
    Then texts in the selected cells are vertically stacked
    When some cells are selected and the Text and Cell Properties dialog is entered and the Alignment tab page is activated
    And Asian layout mode is clicked several times
    Then the state of Asian layout mode changes between Checked and Unchecked
    When Asian layout mode is checked and OK is clicked
    Then texts in the selected cells display properly
    When all cells are selected
    And Asian layout mode is checked in the Format Cells dialog
    Then the state of Asian layout mode is Don't care if there are more than one states in selected cells
    When Asian layout mode is clicked several times
    Then the state of Asian layout mode changes among Checked, Unchecked and Don't care
    When Asian layout mode is set as Don't care and OK is clicked
    Then cells in the selected range keep their original state respectively
    When the selection and dialog steps are repeated and Vertically stacked is set as Unchecked and OK is clicked
    Then none of the cells in the selected range is in Asian layout mode
    When the selection and dialog steps are repeated and Vertically stacked is set as Checked and OK is clicked
    Then all cells in the selected range are in Asian layout mode
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    When the file is saved and closed
    And the file is re-opened and checked
    Then Vertically stacked states are saved properly
