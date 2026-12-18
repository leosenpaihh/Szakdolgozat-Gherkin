# Csoport: 52
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
# Teszt: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
# Teszt: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html

Feature: Extend text and cell properties for numbers

  Background:
    Given a new spreadsheet is created

  Scenario: Verify cell properties for Date category
    Given a number is input into a cell
    When the user enters the Format Cells dialog and activates the Numbers tab
    Then the category should be General by default
    When the user changes the category to Date
    Then the category is changed and the default date format is selected with updated preview
    When the user clicks the OK button
    Then the default date format should be applied properly
    When the user repeats category change steps with different options
    Then the specific date format should be applied properly
    When the user inputs a number into another cell and repeats the steps
    And the user selects both cells
    And the user enters the Format Cells dialog and activates the Numbers tab
    Then the category should be General
    When the user changes the category to Date and specifies a format
    And the user clicks the OK button
    Then the specific date format should be applied to selected cells
    When the user performs undo and redo operations
    Then undo and redo should perform properly
    When the user saves, closes, and reopens the file
    Then the file should be saved properly

  Scenario: Verify cell properties for Language selection
    Given a decimal is input into a cell
    When the user enters the Format Cells dialog and activates the Numbers tab
    Then the category should be General by default
    When the user changes the category
    Then the Language list is enabled and the default format is selected
    When the user selects an option from the Language list
    Then the language is changed and the available formats update
    When the user selects an option from the format list
    Then the specific format is selected and the preview updates
    When the user repeats selecting language and format options
    And the user clicks the OK button
    Then the specific format should be applied properly
    When the user performs undo and redo operations
    Then undo and redo should perform properly
    When the user saves, closes, and reopens the file
    Then the file should be saved properly

  Scenario: Verify cell properties for Percent category
    Given a decimal is input into a cell
    When the user enters the Format Cells dialog and activates the Numbers tab
    Then the category should be General by default
    When the user changes the category to Percent
    Then the category is changed and the default percent format is selected with updated preview
    When the user clicks the OK button
    Then the default percent format should be applied properly
    When the user repeats changing categories and selecting format options
    Then the specific percent format should be applied properly
    When the user inputs a decimal into another cell and repeats the steps
    And the user selects both cells
    And the user enters the Format Cells dialog and activates the Numbers tab
    Then the category should be General
    When the user changes the category to Percent and specifies a format
    And the user clicks the OK button
    Then the specific percent format should be applied to selected cells
    When the user performs undo and redo operations
    Then undo and redo should perform properly
    When the user saves, closes, and reopens the file
    Then the file should be saved properly
