# Csoport: 50
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Cell Properties Numbers Format Code

  Scenario: Apply number format code with color sections
    Given a new spreadsheet is created
    When a decimal is entered into a cell and the cell is selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the Category should be General as default
    And the Format code field should be disabled
    When the category is changed
    Then the default format in the format list is selected
    And the related format code displays in the Format code field
    When a customized format code with color sections is entered into the Format code field
    Then the customized format code is entered
    And the preview in the preview field updates properly
    When the Add button is clicked for the non-duplicate customized format code
    Then the new format is added into the format list of the related category
    When the OK button is clicked
    Then the new format is properly applied
    When steps 2 to 7 are repeated several times
    Then the results are consistent
    When a decimal is entered into a cell and a customized format is applied via dialog
    Then the specific format is properly applied
    When steps 9 and 10 are repeated several times
    Then the results are consistent
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    And customized format codes are not removed when undo is performed
    When the file is saved and closed and then reopened
    Then the file is saved properly

  Scenario: Apply number format code with decimal placeholders
    Given a new spreadsheet is created
    When a decimal is entered into a cell and the cell is selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the Category should be General as default
    And the Format code field should be disabled
    When the category is changed
    Then the default format in the format list is selected
    And the related format code displays in the Format code field
    When a customized format code using #/0/? placeholders is entered into the Format code field
    Then the customized format code is entered
    And the preview in the preview field updates properly
    When the Add button is clicked for the non-duplicate customized format code
    Then the new format is added into the format list of the related category
    When the OK button is clicked
    Then the new format is properly applied
    When steps 2 to 7 are repeated several times
    Then the results are consistent
    When a decimal is entered into a cell and a customized format is applied via dialog
    Then the specific format is properly applied
    When steps 9 and 10 are repeated several times
    Then the results are consistent
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    And customized format codes are not removed when undo is performed
    When the file is saved and closed and then reopened
    Then the file is saved properly

  Scenario: Apply number format code using native characters
    Given a new spreadsheet is created
    When a decimal is entered into a cell and the cell is selected
    And the Format Cells dialog is opened on the Numbers tab
    Then the Category should be General as default
    And the Format code field should be disabled
    When the category is changed
    Then the default format in the format list is selected
    And the related format code displays in the Format code field
    When a customized format code displaying numbers using native characters is entered into the Format code field
    Then the customized format code is entered
    And the preview in the preview field updates properly
    When the Add button is clicked for the non-duplicate customized format code
    Then the new format is added into the format list of the related category
    When the OK button is clicked
    Then the new format is properly applied
    When steps 2 to 7 are repeated several times
    Then the results are consistent
    When a decimal is entered into a cell and a customized format is applied via dialog
    Then the specific format is properly applied
    When steps 9 and 10 are repeated several times
    Then the results are consistent
    When undo is performed several times and redo is performed several times
    Then undo and redo perform properly
    And customized format codes are not removed when undo is performed
    When the file is saved and closed and then reopened
    Then the file is saved properly
