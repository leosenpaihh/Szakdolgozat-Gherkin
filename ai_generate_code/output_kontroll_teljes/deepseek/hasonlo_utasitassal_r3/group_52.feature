# Csoport: 52
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html

Feature: Cell Properties Numbers Formatting

  Scenario: Apply and modify date format for numbers
    Given a new spreadsheet is created
    When I input a number into a cell and select the cell
    And I open the Format Cells dialog and activate the Numbers tab
    Then the category should be General by default
    When I change the category to Date
    Then the category is changed and the default date format is selected with the preview updated
    When I click the OK button
    Then the default date format should be applied properly
    When I repeat changing to Date category and selecting different formats several times
    Then the specific date format should be applied properly
    When I input a number into another cell and repeat the date formatting steps
    Then the specific date format should be applied properly
    When I select both cells and open the Format Cells dialog Numbers tab
    Then the category should be General when the date formats differ
    When I change the category to Date and specify a format then click OK
    Then the specific date format should be applied to the selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file and reopen it
    Then the file should be saved properly

  Scenario: Apply and modify language format for numbers
    Given a new spreadsheet is created
    When I input a decimal into a cell and select the cell
    And I open the Format Cells dialog and activate the Numbers tab
    Then the category should be General by default
    When I change the category
    Then the language list is enabled and the default format is selected
    When I select an option from the language list
    Then the language is changed and the available formats update with the default format selected
    When I select an option from the format list
    Then the specific format is selected and the preview is updated
    When I repeat selecting language and format options several times
    Then the preview updates properly each time
    When I repeat the category and format selection steps several times
    Then the preview updates properly each time
    When I click the OK button
    Then the specific format should be applied properly
    When I repeat the formatting steps several times
    Then the specific format should be applied properly
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file and reopen it
    Then the file should be saved properly

  Scenario: Apply and modify percent format for numbers
    Given a new spreadsheet is created
    When I input a decimal into a cell and select the cell
    And I open the Format Cells dialog and activate the Numbers tab
    Then the category should be General by default
    When I change the category to Percent
    Then the category is changed and the default percent format is selected with the preview updated
    When I click the OK button
    Then the default percent format should be applied properly
    When I repeat changing to Percent category and selecting different formats several times
    Then the specific percent format should be applied properly
    When I input a decimal into another cell and repeat the percent formatting steps
    Then the specific percent format should be applied properly
    When I select both cells and open the Format Cells dialog Numbers tab
    Then the category should be General when the percent formats differ
    When I change the category to Percent and specify a format then click OK
    Then the specific percent format should be applied to the selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file and reopen it
    Then the file should be saved properly
