# Csoport: 169
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-401_FunctionCombine_manual_input_and_mouse_select_data_to_value_field_00087.html

Feature: Cell Formatting and Data Validity

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Verify text alignment shrink to fit cell size
    Given a cell with text that does not fit in the cell size
    When I open the Format Cells dialog and go to the Alignment tab
    And I toggle the Shrink to fit cell size option <initial_action>
    Then the state of the checkbox changes
    When I set Shrink to fit cell size to <setting>
    And I click OK
    Then the selected cells reflect the <expected_result>

    Examples:
      | initial_action | setting   | expected_result |
      | several times  | Checked   | texts display properly |
      | several times  | Unchecked | none of the cells are shrank |
      | several times  | Checked   | all cells are shrank |

  Scenario: Verify cell range selection state handling for shrink to fit
    Given a selection of multiple cells with different shrink to fit states
    When I open the Text and Cell Properties dialog
    Then the Shrink to fit cell size state is Don't care
    When I click on Shrink to fit cell size several times
    Then the state cycles among Checked, Unchecked, and Don't care
    When I set the state to Don't care and click OK
    Then the cells in the range keep their original states respectively

  Scenario: Verify Undo Redo and Persistence for shrink to fit
    Given I have applied shrink to fit settings to cells
    When I perform undo several times
    And I perform redo several times
    Then the undo and redo actions perform properly
    When I save and close the file
    And I re-open the file
    Then the shrink states are saved properly

  Scenario: Verify manual input of cell range in Validity dialog
    Given the Data Validity dialog is open on the Criteria tab
    When I select Cell range from Allow
    And I click the Shrink button
    Then the shrink window pops up
    When I input a legal value into the shrink window
    And I click the Shrink button
    Then the shrink window closes and focus returns to the Validity dialog
    When I click OK in the Validity dialog
    Then the validation rule is applied successfully
