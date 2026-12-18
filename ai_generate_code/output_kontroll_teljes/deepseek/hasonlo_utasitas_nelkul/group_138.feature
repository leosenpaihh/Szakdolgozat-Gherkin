# Csoport: 138
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html

Feature: Cell Properties Numbers Formatting

  Scenario: Negative numbers red formatting
    Given a new spreadsheet is created
    When I input numbers including positive, negative, whole number, and decimal into some cells and select the cells
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the Category should be General by default and the Negative numbers red check box should be disabled
    When I change category several times
    Then the Negative numbers red check box is enabled only when category is Number, Percent, or Currency
    When I change category to Number, Percent, or Currency
    Then the Category is changed and the default format in format list is selected and the Negative numbers red check box is enabled
    When I check on the Negative numbers red check box
    Then the check box is checked and the preview in preview field updates properly
    When I click OK button
    Then the specified number format is applied properly and negative numbers display in red
    When I select some of the cells and check off the Negative numbers red check box in dialog
    Then selected negative numbers display in default color
    When I repeat the category change and checkbox steps several times with different categories Number, Percent, and Currency
    Then the same expected behavior applies
    When I undo several times and then redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I open the file
    Then the file is saved properly

  Scenario: Thousands separator formatting
    Given a new spreadsheet is created
    When I input numbers into some cells and select the cells
    And I enter the Format Cells dialog and activate the Numbers tab
    Then the Category should be General by default and the Thousands separator check box should be disabled
    When I change category several times
    Then the Thousands separator check box is enabled only when category is Number, Percent, or Currency
    When I change category to Number, Percent, or Currency
    Then the Category is changed and the default format in format list is selected and the Thousands separator check box is enabled depending on the default format
    When I check on the Thousands separator check box
    Then the check box is checked and the preview in preview field updates properly
    When I click OK button
    Then the specified number format is applied properly and a proper separator is inserted between thousands
    When I select some of the cells and check off the Thousands separator check box in dialog
    Then separators should not be removed
    When I repeat the category change and checkbox steps several times with different categories Number, Percent, and Currency
    Then the same expected behavior applies
    When I undo several times and then redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I open the file
    Then the file is saved properly
