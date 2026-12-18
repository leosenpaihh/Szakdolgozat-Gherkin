# Cluster: 82
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Cell Properties Alignment Tests

  Background:
    Given a new spreadsheet is created

  Scenario Outline: Test Shrink to fit cell size functionality
    When I input many texts into a cell that cannot display completely
    And I select the cell
    And I enter 'Format Cells' dialog and activate the Alignment tab page
    And I click on Shrink to fit cell size several times
    Then the state of Shrink to fit cell size changes between 'Checked' and 'Unchecked'
    When I check on Shrink to fit cell size and click OK button
    Then texts in the selected cell display properly
    When I select a cell range which covers the cell mentioned
    Then the cells are selected
    When I check Shrink to fit cell size in Text and Cell Properties dialog
    Then the state of Shrink to fit cell size is 'Don't care' if there are more than one states in selected cells
    When I click on Shrink to fit cell size several times
    Then the state of Shrink to fit cell size changes among 'Checked', 'Unchecked' and 'Don't care'
    When I set Shrink to fit cell size as 'Don't care' and click OK button
    Then cells in selected range should keep their original state respectively
    When I repeat steps with setting Shrink to fit cell size as 'Unchecked' and click OK button
    Then no cell in selected range is shrank
    When I repeat steps with setting Shrink to fit cell size as 'Checked' and click OK button
    Then all cells in selected range are shrank
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then shrank states should be saved properly

  Scenario Outline: Test Asian layout mode functionality
    When I check on 'Show UI elements for East Asian writings' in Tools - Options - Language Settings - Languages
    And I input some contents into cells and select them
    And I enter 'Format Cells' dialog and activate the Alignment tab page
    And I click on Vertically stacked several times
    Then the state of Vertically stacked changes between 'Checked' and 'Unchecked' and Text degrees and Reference edge are disabled when Vertically stacked is checked
    When I check on Vertically stacked and click OK button
    Then texts in selected cells should be vertically stacked
    When I select the cells mentioned and enter Text and Cell Properties dialog and activate the Alignment tab page
    And I click on Asian layout mode several times
    Then the state of Asian layout mode changes between 'Checked' and 'Unchecked'
    When I check on Asian layout mode and click OK button
    Then texts in selected cells should display properly
    When I select all cells mentioned
    Then the state of Asian layout mode is 'Don't care' if there are more than one states in selected cells
    When I click on Asian layout mode several times
    Then the state of Asian layout mode changes among 'Checked', 'Unchecked' and 'Don't care'
    When I set Asian layout mode as 'Don't care' and click OK button
    Then cells in selected range should keep their original state respectively
    When I repeat steps with setting Vertically stacked as 'Unchecked' and click OK button
    Then no cell in selected range is in Asian layout mode
    When I repeat steps with setting Vertically stacked as 'Checked' and click OK button
    Then all cells in selected range are in Asian layout mode
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I re-open the file
    Then vertically stacked states should be saved properly