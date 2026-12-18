# Csoport: 52
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html

Feature: Cell Properties Modification for Numbers

  Background:
    Given a new spreadsheet is created

  Scenario: Verify text cell properties can be applied/modified for Date
    When I input a number into one cell, then select the cell
    And I enter 'Format Cells' dialog and active Numbers tab
    Then category should be General as default
    When I change category to Date
    Then category is changed, default date format is selected, and preview should update properly
    When I click OK button
    Then default date format should be applied properly
    When I repeat changing category several times with other options
    Then specific date format should be applied properly
    When I input a number into another cell, then repeat the steps
    Then specific date format should apply again
    When I select the two cells
    And I enter 'Format Cells' dialog and active Numbers tab
    Then category should be General, once date formats of two cells are different
    When I change category to Date, and specify a format, then click OK button
    Then specific date format should be applied to selected cells
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close file
    When I open the file
    Then file should be saved properly

  Scenario: Verify text cell properties can be applied/modified for Language
    When I input a decimal into one cell, then select the cell
    And I enter 'Format Cells' dialog and active Numbers tab
    Then category should be General by default
    When I change category
    Then language list is enabled, and default format is selected
    When I select an option from Language list
    Then language is changed, available formats should update, and default format is selected
    When I select an option from format list
    Then specific format is selected, and preview should update properly
    When I repeat selecting from language and format lists several times
    Then specific format should be applied properly
    When I click OK button
    Then specific format should be applied properly
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close file
    When I open the file
    Then file should be saved properly

  Scenario: Verify text cell properties can be applied/modified for Percent
    When I input a decimal into one cell, then select the cell
    And I enter 'Format Cells' dialog and active Numbers tab
    Then category should be General as default
    When I change category to Percent
    Then category is changed, default percent format is selected, and preview should update properly
    When I click OK button
    Then default percent format should be applied properly
    When I repeat changing category several times with other options
    Then specific percent format should be applied properly
    When I input a decimal into another cell, then repeat the steps
    Then specific percent format should apply again
    When I select the two cells
    And I enter 'Format Cells' dialog and active Numbers tab
    Then category should be General, once percent formats of two cells are different
    When I change category to Percent, and specify a format, then click OK button
    Then specific percent format should be applied to selected cells
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close file
    When I open the file
    Then file should be saved properly
