# Csoport: 82
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
# Teszt: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html

Feature: Text and Cell Properties Alignment - Shrink to fit cell size

  Scenario: TC1_01 New spreadsheet created
    Given a new spreadsheet is needed
    When I create a new spreadsheet
    Then the new spreadsheet is created

  Scenario: TC1_02 Input long text into a cell and select it
    Given a spreadsheet cell with many texts that cannot display completely in one cell
    When I select that cell
    Then the cell is selected

  Scenario: TC1_03 Open Format Cells Alignment tab
    Given a cell is selected
    When I enter the Format Cells dialog
    And I activate the Alignment tab page
    Then the Alignment tab page is active

  Scenario: TC1_04 Toggle Shrink to fit cell size
    Given the Alignment tab page is active
    When I click on Shrink to fit cell size several times
    Then the state of Shrink to fit cell size changes between Checked and Unchecked

  Scenario: TC1_05 Enable Shrink to fit cell size
    Given the Alignment tab page is active
    When I check Shrink to fit cell size
    And I click OK
    Then texts in the selected cell display properly

  Scenario: TC1_06 Select a cell range covering the modified cell
    Given a cell with Shrink to fit cell size enabled exists
    When I select a cell range that covers that cell
    Then the cells in the range are selected

  Scenario: TC1_07 Check Shrink to fit cell size with mixed states
    Given a selected cell range has more than one state of Shrink to fit cell size
    When I check Shrink to fit cell size in the Text and Cell Properties dialog
    Then the state of Shrink to fit cell size is Don't care

  Scenario: TC1_08 Toggle Shrink to fit cell size in mixed selection
    Given a selected cell range has mixed states
    When I click on Shrink to fit cell size several times
    Then the state changes among Checked, Unchecked and Don't care

  Scenario: TC1_09 Set Shrink to fit cell size to Don't care
    Given a selected cell range has mixed states
    When I set Shrink to fit cell size as Don't care
    And I click OK
    Then the cells in the selected range keep their original state respectively

  Scenario: TC1_10 Set Shrink to fit cell size to Unchecked
    Given a selected cell range has mixed states
    When I set Shrink to fit cell size as Unchecked
    And I click OK
    Then none of the cells in the selected range is shrunk

  Scenario: TC1_11 Set Shrink to fit cell size to Checked
    Given a selected cell range has mixed states
    When I set Shrink to fit cell size as Checked
    And I click OK
    Then all cells in the selected range are shrunk

  Scenario: TC1_12 Undo and redo operations
    Given shrink operations have been applied
    When I undo several times
    And I redo several times
    Then undo and redo perform properly

  Scenario: TC1_13 Save and close file
    Given the spreadsheet has been modified
    When I save and close the file
    Then the file is saved and closed

  Scenario: TC1_14 Re-open file and verify shrank states
    Given the file has been saved and closed
    When I re-open the file and check
    Then the shrunk states are saved properly

Feature: Text and Cell Properties Alignment - Asian layout mode

  Scenario: TC2_01 New spreadsheet created
    Given a new spreadsheet is needed
    When I create a new spreadsheet
    Then the new spreadsheet is created

  Scenario: TC2_02 Enable East Asian UI elements
    Given a new spreadsheet is created
    When I check Show UI elements for East Asian writings in Tools Options Language Settings Languages
    Then the setting is enabled

  Scenario: TC2_03 Input contents into cells and select them
    Given a spreadsheet exists
    When I input some contents into some cells
    And I select those cells
    Then the cells are selected

  Scenario: TC2_04 Open Format Cells Alignment tab
    Given cells are selected
    When I enter the Format Cells dialog
    And I activate the Alignment tab page
    Then the Alignment tab page is active

  Scenario: TC2_05 Toggle Vertically stacked
    Given the Alignment tab page is active
    When I click on Vertically stacked several times
    Then the state of Vertically stacked changes between Checked and Unchecked
    And Text degrees and Reference edge are disabled when Vertically stacked is checked

  Scenario: TC2_06 Enable Vertically stacked
    Given the Alignment tab page is active
    When I check Vertically stacked
    And I click OK
    Then texts in the selected cells are vertically stacked

  Scenario: TC2_07 Open Text and Cell Properties Alignment tab
    Given some cells have been modified
    When I select the cells mentioned earlier
    And I enter the Text and Cell Properties dialog
    And I activate the Alignment tab page
    Then the Alignment tab page is active

  Scenario: TC2_08 Toggle Asian layout mode
    Given the Alignment tab page is active
    When I click on Asian layout mode several times
    Then the state of Asian layout mode changes between Checked and Unchecked

  Scenario: TC2_09 Enable Asian layout mode
    Given the Alignment tab page is active
    When I check Asian layout mode
    And I click OK
    Then texts in the selected cells display properly

  Scenario: TC2_10 Check Asian layout mode with mixed states
    Given all cells mentioned earlier are selected
    When I check Asian layout mode in the Format Cells dialog
    Then the state of Asian layout mode is Don't care if there are more than one states in the selected cells

  Scenario: TC2_11 Toggle Asian layout mode in mixed selection
    Given the selected cell range has mixed states
    When I click on Asian layout mode several times
    Then the state changes among Checked, Unchecked and Don't care

  Scenario: TC2_12 Set Asian layout mode to Don't care
    Given the selected cell range has mixed states
    When I set Asian layout mode as Don't care
    And I click OK
    Then the cells in the selected range keep their original state respectively

  Scenario: TC2_13 Set Vertically stacked to Unchecked
    Given the selected cell range has mixed states
    When I set Vertically stacked as Unchecked
    And I click OK
    Then none of the cells in the selected range is in Asian layout mode

  Scenario: TC2_14 Set Vertically stacked to Checked
    Given the selected cell range has mixed states
    When I set Vertically stacked as Checked
    And I click OK
    Then all cells in the selected range are in Asian layout mode

  Scenario: TC2_15 Undo and redo operations
    Given layout mode operations have been applied
    When I undo several times
    And I redo several times
    Then undo and redo perform properly

  Scenario: TC2_16 Save and close file
    Given the spreadsheet has been modified
    When I save and close the file
    Then the file is saved and closed

  Scenario: TC2_17 Re-open file and verify Vertically stacked states
    Given the file has been saved and closed
    When I re-open the file and check
    Then the Vertically stacked states are saved properly
