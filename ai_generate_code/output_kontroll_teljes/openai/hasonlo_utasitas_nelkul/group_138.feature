# Csoport: 138
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html

Feature: Cell Properties Formatting

  Background: 
    Given a new spreadsheet is created

  Scenario: Verify negative numbers are displayed in red
    When I input numbers including negative numbers into some cells
    And I enter 'Format Cells' dialog and activate Numbers tab
    Then the category should be General by default
    And the Negative numbers red check box should be disabled
    When I change category several times
    Then the Negative numbers red check box is enabled only when category is Number, Percent or Currency
    When I change category to Number, Percent or Currency
    Then category is changed and the Negative numbers red check box is enabled
    When I check on the Negative numbers red check box
    Then the check box is checked
    And the preview in preview field updates properly
    When I click the OK button
    Then the specified number format is applied properly and negative numbers display in red
    When I select some of the cells and uncheck the Negative numbers red check box in the dialog
    Then selected negatives display in default color
    When I repeat the process with different categories (Number/Percent/Currency)
    Then the results are the same
    When I undo several times and then redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I open the file
    Then the file is saved properly

  Scenario: Verify thousands separator is applied correctly
    When I input numbers into some cells
    And I enter 'Format Cells' dialog and activate Numbers tab
    Then the category should be General by default
    And the Thousands separator check box should be disabled
    When I change category several times
    Then the Thousands separator check box is enabled only when category is Number, Percent or Currency
    When I change category to Number, Percent or Currency
    Then the category is changed and the Thousands separator check box is enabled
    When I check on the Thousands separator check box
    Then the check box is checked
    And the preview in the preview field updates properly
    When I click the OK button
    Then the specified number format is applied properly and proper separator is inserted between thousands
    When I select some of the cells and uncheck the Thousands separator check box in the dialog
    Then separators should not be removed
    When I repeat the process with different categories (Number/Percent/Currency)
    Then the results are the same
    When I undo several times and then redo several times
    Then undo and redo perform properly
    When I save and close the file
    And I open the file
    Then the file is saved properly
