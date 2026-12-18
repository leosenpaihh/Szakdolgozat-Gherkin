# Csoport: 169
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Text cell properties alignment shrink to fit cell size

  Scenario: Apply and modify shrink to fit cell size properties
    Given a new spreadsheet is created
    When many texts are input into a cell so that texts cannot display completely in one cell and the cell is selected
    And the Format Cells dialog is opened and the Alignment tab page is activated
    And Shrink to fit cell size is clicked several times
    Then the state of Shrink to fit cell size changes between Checked and Unchecked
    When Shrink to fit cell size is checked and OK is clicked
    Then texts in the selected cell display properly

  Scenario: Shrink to fit cell size state in multi-cell selection
    Given a cell with shrink to fit cell size applied and a cell range covering it is selected
    When Shrink to fit cell size is checked in the Text and Cell Properties dialog
    Then the state of Shrink to fit cell size is Don't care if there are more than one states in selected cells
    When Shrink to fit cell size is clicked several times
    Then the state of Shrink to fit cell size changes among Checked, Unchecked and Don't care

  Scenario Outline: Apply shrink to fit cell size states to selected range
    Given a cell range is selected with mixed shrink to fit cell size states
    When Shrink to fit cell size is set to <state> and OK is clicked
    Then <expected_result>

    Examples:
      | state       | expected_result                                      |
      | Don't care  | cells in selected range keep original state respectively |
      | Unchecked   | none cell in selected range is shrank                |
      | Checked     | all cells in selected range are shrank               |

  Scenario: Undo redo and save shrink to fit cell size states
    Given shrink to fit cell size states are applied to cells
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    When the file is saved closed reopened and checked
    Then shrank states are saved properly

Feature: Function combine manual input and mouse select data to value field

  Scenario: Manually input legal cell range in shrink window
    Given the application is launched successfully
    And a SC document is created successfully
    When Data Validity is clicked
    Then the Validity dialog pops up
    When the Criteria tab is switched and Cell range is selected from Allow and Shrink is clicked
    Then the Shrink window pops up
    When a legal value is directly input into the shrink window and Shrink is clicked
    Then the Shrink window closes and the Validity dialog is shown again
    When OK is clicked in the Validity dialog
    Then the dialog closes successfully
