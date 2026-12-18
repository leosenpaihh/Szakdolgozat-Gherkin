# Csoport: 138
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-287_Extend_Text__Cell_Properties_Numbers_Negative_numbers_red.html
# Teszt: AOOTest-290_Extend_Text__Cell_Properties_Numbers_Thousands_separator.html

Feature: Cell Properties Numbers - Negative Numbers Red and Thousands Separator

  Background:
    Given A new spreadsheet is created

  Scenario: Verify Negative numbers red functionality
    Given I have input positive and negative numbers into selected cells
    When I enter the Format Cells dialog and activate the Numbers tab
    Then The category should be General and Negative numbers red check box should be disabled
    And The Negative numbers red check box is enabled only when category is Number, Percent or Currency
    When I change category to Number, Percent or Currency
    Then The Negative numbers red check box is enabled
    When I check on Negative numbers red check box
    Then The preview field should update
    When I click OK button
    Then The specified number format is applied and negative numbers display in red
    When I uncheck Negative numbers red check box in dialog
    Then Selected negative numbers should display in default color
    And Undo and redo should perform properly
    And The file should be saved and opened properly

  Scenario Outline: Verify Thousands separator functionality
    Given I have input numbers into selected cells
    When I enter the Format Cells dialog and activate the Numbers tab
    Then The category should be General and Thousands separator check box should be disabled
    And The Thousands separator check box is enabled only when category is <category>
    When I change category to <category>
    Then The Thousands separator check box is enabled
    When I check on Thousands separator check box
    Then The preview field should update
    When I click OK button
    Then The specified number format is applied and proper separator is inserted between thousands
    And Undo and redo should perform properly
    And The file should be saved and opened properly

    Examples:
      | category |
      | Number   |
      | Percent  |
      | Currency |
