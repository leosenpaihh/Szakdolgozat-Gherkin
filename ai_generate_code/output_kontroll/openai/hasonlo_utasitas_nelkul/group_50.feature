# Csoport: 50
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Extend Text Cell Properties for Numbers Format Code

  Background: 
    Given a new spreadsheet

  Scenario: Modify number format code for colors
    When I enter a decimal into one cell, then select the cell
    And I enter 'Format Cells' dialog and active Numbers tab
    Then the category should be General as default, and the Format code field is disabled
    When I change the category
    Then the category is changed, default format in format list is selected, and related format code displays in the Format code field
    When I enter my format code (including specific colors) into the Format code field
    Then customized format code is entered, and the preview in preview field should update properly
    When I ensure the customized format code is not duplicated with any pre-defined one, and click the Add button
    Then new format is added into the format list of related category
    When I click the OK button
    Then new format should be properly applied
    When I repeat steps 2 to 7 several times
    Then the same outcomes are observed
    When I enter a decimal into one cell, then select the cell
    And I apply a customized format via dialog
    Then specific format should be properly applied
    When I repeat steps 9 and 10 several times
    Then the same outcomes are observed
    When I undo several times, then redo several times
    Then undo and redo should perform properly, and customized format codes should not be removed when performing undo
    When I save and close the file
    When I open the file
    Then the file should be saved properly

  Scenario: Modify number format code for decimal places
    When I enter a decimal into one cell, then select the cell
    And I enter 'Format Cells' dialog and active Numbers tab
    Then the category should be General as default, and the Format code field is disabled
    When I change the category
    Then the category is changed, default format in format list is selected, and related format code displays in the Format code field
    When I enter my format code (using #/0/?) into the Format code field
    Then customized format code is entered, and the preview in preview field should update properly
    When I ensure the customized format code is not duplicated with any pre-defined one, and click the Add button
    Then new format is added into the format list of related category
    When I click the OK button
    Then new format should be properly applied
    When I repeat steps 2 to 7 several times
    Then the same outcomes are observed
    When I enter a decimal into one cell, then select the cell
    And I apply a customized format via dialog
    Then specific format should be properly applied
    When I repeat steps 9 and 10 several times
    Then the same outcomes are observed
    When I undo several times, then redo several times
    Then undo and redo should perform properly, and customized format codes should not be removed when performing undo
    When I save and close the file
    When I open the file
    Then the file should be saved properly

  Scenario: Modify number format code to use native characters
    When I enter a decimal into one cell, then select the cell
    And I enter 'Format Cells' dialog and active Numbers tab
    Then the category should be General as default, and the Format code field is disabled
    When I change the category
    Then the category is changed, default format in format list is selected, and related format code displays in the Format code field
    When I enter my format code (display number using native characters) into the Format code field
    Then customized format code is entered, and the preview in preview field should update properly
    When I ensure the customized format code is not duplicated with any pre-defined one, and click the Add button
    Then new format is added into the format list of related category
    When I click the OK button
    Then new format should be properly applied
    When I repeat steps 2 to 7 several times
    Then the same outcomes are observed
    When I enter a decimal into one cell, then select the cell
    And I apply a customized format via dialog
    Then specific format should be properly applied
    When I repeat steps 9 and 10 several times
    Then the same outcomes are observed
    When I undo several times, then redo several times
    Then undo and redo should perform properly, and customized format codes should not be removed when performing undo
    When I save and close the file
    When I open the file
    Then the file should be saved properly
