# Csoport: 52
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html

Feature: Cell Properties Numbers Formatting

  Scenario: Apply and modify date number formats
    Given a new spreadsheet is created
    When I input a number into one cell and select the cell
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General as default
    When I change the category to Date
    Then the category is changed and the default date format is selected and the preview updates properly
    When I click the OK button
    Then the default date format should be applied properly
    When I repeat steps 3 to 5 several times and select other options in the Format list
    Then the specific date format should be applied properly
    When I input a number into another cell and repeat steps 3 to 5
    Then the specific date format should be applied properly
    When I select the two cells mentioned in steps 2 and 7
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General once date formats of two cells are different
    When I change the category to Date and specify a format and click the OK button
    Then the specific date format should be applied to the selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

  Scenario: Apply and modify language number formats
    Given a new spreadsheet is created
    When I input a decimal into one cell and select the cell
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General by default
    When I change the category
    Then the language list is enabled and the default format is selected
    When I select an option from the Language list
    Then the language is changed and the available formats in the format list update and the default format is selected
    When I select an option from the format list
    Then the specific format is selected and the preview in the preview field updates properly
    When I repeat steps 5 and 6 several times
    Then the specific format is selected and the preview updates properly
    When I repeat steps 4 to 7 several times
    Then the specific format is selected and the preview updates properly
    When I click the OK button
    Then the specific format should be applied properly
    When I repeat steps 2 to 9 several times
    Then the specific format should be applied properly
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

  Scenario: Apply and modify percent number formats
    Given a new spreadsheet is created
    When I input a decimal into one cell and select the cell
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General as default
    When I change the category to Percent
    Then the category is changed and the default percent format is selected and the preview updates properly
    When I click the OK button
    Then the default percent format should be applied properly
    When I repeat steps 3 to 5 several times and select other options in the Format list
    Then the specific percent format should be applied properly
    When I input a decimal into another cell and repeat steps 3 to 5
    Then the specific percent format should be applied properly
    When I select the two cells mentioned in steps 2 and 7
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the category should be General once percent formats of two cells are different
    When I change the category to Percent and specify a format and click the OK button
    Then the specific percent format should be applied to the selected cells
    When I undo several times and redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly
