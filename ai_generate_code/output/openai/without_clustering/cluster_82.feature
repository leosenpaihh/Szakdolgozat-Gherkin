# Cluster: 82
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-275_Extend_Text__Cell_Properties_Alignment_Shrink_to_fit_cell_size.html
Feature: Text Cell Properties Alignment - Shrink to Fit Cell Size

  Background:
    Given a new spreadsheet is created
  
  Scenario: Verify text cell properties can be modified properly
    When input many texts into a cell, so that texts cannot display completely in one cell
    And select the cell
    And enter 'Format Cells' dialog then active Alignment tab page
    And click on Shrink to fit cell size several times
    Then the state of Shrink to fit cell size changes between 'Checked' and 'Unchecked'
    When check on Shrink to fit cell size, then click OK button
    Then texts in selected cell display properly
    When select a cell range which covers the cell mentioned in step 2
    Then cells are selected
    When check Shrink to fit cell size in Text and Cell Properties dialog
    Then the state of Shrink to fit cell size is 'Don't care' if there are more than one states in selected cells
    When click on Shrink to fit cell size several times
    Then the state of Shrink to fit cell size changes among 'Checked', 'Unchecked' and 'Don't care'
    When set Shrink to fit cell size as 'Don't care' then click OK button
    Then cells in selected range should keep original state respectively
    When repeat steps 6 and 7, then set Shrink to fit cell size as 'Unchecked' and click OK button
    Then none cell in selected range is shrank
    When repeat steps 6 and 7, then set Shrink to fit cell size as 'Checked' and click OK button
    Then all cells in selected range are shrank
    When undo several times, then redo several times
    Then undo and redo should perform properly
    When save and close file
    And re-open the file and check
    Then shrank states should be saved properly

# Source: AOOTest-273_Extend_Text__Cell_Properties_Alignment_Asian_layout_mode.html
Feature: Verify Text Cell Properties Alignment in Asian Layout Mode

  Background:
    Given 'Enable for Asian language' is checked in Preferences

  Scenario: Modify text cell properties alignment in Asian layout mode
    Given a new spreadsheet is created
    And I check on 'Show UI elements for East Asian writings' in Tools - Options - Language Settings - Languages
    And I input some contents into some cells, then select the cells
    When I enter 'Format Cells' dialog then activate Alignment tab page
    And I click on Vertically stacked several times
    Then the state of Vertically stacked changes between 'Checked' and 'Unchecked'
    And text degrees and Reference edge are disabled when Vertically stacked is checked
    When I check on Vertically stacked, then click OK button
    Then texts in selected cells should be vertically stacked
    Given I select some cells mentioned in step 3, then enter Text and Cell Properties dialog and activate Alignment tab page
    When I click on Asian layout mode several times
    Then the state of Asian layout mode changes between 'Checked' and 'Unchecked'
    When I check on Asian layout mode, then click OK button
    Then texts in selected cells should display properly
    Given I select all cells mentioned in step 2
    When I check Asian layout mode in 'Format Cells' dialog
    Then the state of Asian layout mode is 'Don't care' if there are more than one states in selected cells
    When I click on Asian layout mode several times
    Then the state of Asian layout mode changes among 'Checked', 'Unchecked' and 'Don't care'
    When I set Asian layout mode as 'Don't care' then click OK button
    Then cells in selected range should keep original state respectively
    When I repeat steps 6 and 7, then set Vertically stacked as 'Unchecked' and click OK button
    Then none cell in selected range is in Asian layout mode
    When I repeat steps 6 and 7, then set Vertically stacked as 'Checked' and click OK button
    Then all cells in selected range are in Asian layout mode
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file and check
    Then vertically stacked states should be saved properly

