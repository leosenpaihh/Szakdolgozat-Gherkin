# Csoport: 82
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html

Feature: Extend Text and Cell Properties Alignment

  Scenario: Verify Shrink to fit cell size alignment
    Given a new spreadsheet is created
    And I input text into a cell such that it does not display completely
    And I select the cell
    When I enter the Format Cells dialog and activate the Alignment tab
    And I click on Shrink to fit cell size several times
    Then the state of Shrink to fit cell size changes between Checked and Unchecked
    When I check Shrink to fit cell size and click OK
    Then the text in the selected cell displays properly
    When I select a cell range covering the previous cell
    And I check Shrink to fit cell size in the Text and Cell Properties dialog
    Then the state of Shrink to fit cell size is Don't care if there are multiple states
    When I click on Shrink to fit cell size several times
    Then the state cycles among Checked, Unchecked, and Don't care
    When I set Shrink to fit cell size as Don't care and click OK
    Then the cells in the range keep their original state
    When I set Shrink to fit cell size as Unchecked and click OK
    Then no cells in the range are shrank
    When I set Shrink to fit cell size as Checked and click OK
    Then all cells in the range are shrank
    And undo and redo perform properly
    When I save and close the file
    And I re-open the file
    Then the shrank states are saved properly

  Scenario: Verify Asian layout mode alignment
    Given a new spreadsheet is created
    And I enable Show UI elements for East Asian writings in Language Settings
    And I input content into cells and select them
    When I enter the Format Cells dialog and activate the Alignment tab
    And I click on Vertically stacked several times
    Then the state changes between Checked and Unchecked
    And Text degrees and Reference edge are disabled when Vertically stacked is checked
    When I check Vertically stacked and click OK
    Then the texts are vertically stacked
    When I select the cells and enter the Alignment tab in Format Cells
    And I click on Asian layout mode several times
    Then the state changes between Checked and Unchecked
    When I check Asian layout mode and click OK
    Then the text displays properly
    When I select all cells and check Asian layout mode
    Then the state is Don't care if there are multiple states
    When I click on Asian layout mode several times
    Then the state cycles among Checked, Unchecked, and Don't care
    When I set Asian layout mode as Don't care and click OK
    Then the cells in the range keep their original state
    When I set Vertically stacked as Unchecked and click OK
    Then no cells are in Asian layout mode
    When I set Vertically stacked as Checked and click OK
    Then all cells in the range are in Asian layout mode
    And undo and redo perform properly
    When I save and close the file
    And I re-open the file
    Then the Vertically stacked states are saved properly
