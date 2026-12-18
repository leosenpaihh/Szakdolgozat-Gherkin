# Csoport: 50
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Extend Text Cell Properties Number Format Codes

  Background:
    Given a new spreadsheet is created

  Scenario: Verify number format code for colors
    When I enter a decimal into one cell, then select the cell
    And I enter 'Format Cells' dialog and active Numbers tab
    Then the category should be General as default, and Format code field is disabled
    When I change category
    Then the category is changed, default format in format list is selected, and related format code displays in Format code field
    When I enter my format code (including specific colors), into Format code field
    Then the customized format code is entered, and preview in preview field should update properly
    When I make sure the customized format code is not duplicated with any pre-defined one, and click Add button
    Then new format is added into format list of related category
    When I click OK button
    Then the new format should be properly applied
    When I repeat steps 2 to 7 several times
    When I enter a decimal into one cell, then select the cell
    When I apply a customized format via dialog
    Then specific format should be properly applied
    When I repeat steps 9 and 10 several times
    When I undo several times, then redo several times
    Then undo and redo should perform properly. Customized format codes should not be removed when performing undo
    When I save and close the file
    Then the file should be saved properly

  Scenario: Verify number format code for decimal places
    When I enter a decimal into one cell, then select the cell
    And I enter 'Format Cells' dialog and active Numbers tab
    Then the category should be General as default, and Format code field is disabled
    When I change category
    Then the category is changed, default format in format list is selected, and related format code displays in Format code field
    When I enter my format code (using #/0/?) into Format code field
    Then the customized format code is entered, and preview in preview field should update properly
    When I make sure the customized format code is not duplicated with any pre-defined one, and click Add button
    Then new format is added into format list of related category
    When I click OK button
    Then the new format should be properly applied
    When I repeat steps 2 to 7 several times
    When I enter a decimal into one cell, then select the cell
    When I apply a customized format via dialog
    Then specific format should be properly applied
    When I repeat steps 9 and 10 several times
    When I undo several times, then redo several times
    Then undo and redo should perform properly. Customized format codes should not be removed when performing undo
    When I save and close the file
    Then the file should be saved properly

  Scenario: Verify number format code for native characters
    When I enter a decimal into one cell, then select the cell
    And I enter 'Format Cells' dialog and active Numbers tab
    Then the category should be General as default, and Format code field is disabled
    When I change category
    Then the category is changed, default format in format list is selected, and related format code displays in Format code field
    When I enter my format code (display number using native characters), into Format code field
    Then the customized format code is entered, and preview in preview field should update properly
    When I make sure the customized format code is not duplicated with any pre-defined one, and click Add button
    Then new format is added into format list of related category
    When I click OK button
    Then the new format should be properly applied
    When I repeat steps 2 to 7 several times
    When I enter a decimal into one cell, then select the cell
    When I apply a customized format via dialog
    Then specific format should be properly applied
    When I repeat steps 9 and 10 several times
    When I undo several times, then redo several times
    Then undo and redo should perform properly. Customized format codes should not be removed when performing undo
    When I save and close the file
    Then the file should be saved properly
