# Csoport: 50
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Extend Text Cell Properties Numbers Format Code

  Scenario: Apply and modify number format code with colors
    Given a new spreadsheet is created
    When I enter a decimal into one cell and select the cell
    And I open the Format Cells dialog and activate the Numbers tab
    Then the Category should be General as default
    And the Format code field should be disabled
    When I change the category
    Then the category is changed
    And the default format in the format list is selected
    And the related format code displays in the Format code field
    When I enter a customized format code including specific colors into the Format code field
    Then the customized format code is entered
    And the preview in the preview field should update properly
    When I ensure the customized format code is not duplicated with any pre-defined one and click Add
    Then the new format is added into the format list of the related category
    When I click OK
    Then the new format should be properly applied
    When I repeat steps 2 to 7 several times
    Then the same results should occur each time
    When I enter a decimal into one cell and select the cell
    And I apply a customized format via the dialog
    Then the specific format should be properly applied
    When I repeat the entry and format application several times
    Then the same results should occur each time
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    And customized format codes should not be removed when performing undo
    When I save and close the file
    And I open the file
    Then the file should be saved properly

  Scenario: Apply and modify number format code with decimal placeholders
    Given a new spreadsheet is created
    When I enter a decimal into one cell and select the cell
    And I open the Format Cells dialog and activate the Numbers tab
    Then the Category should be General as default
    And the Format code field should be disabled
    When I change the category
    Then the category is changed
    And the default format in the format list is selected
    And the related format code displays in the Format code field
    When I enter a customized format code using #, 0, and ? placeholders into the Format code field
    Then the customized format code is entered
    And the preview in the preview field should update properly
    When I ensure the customized format code is not duplicated with any pre-defined one and click Add
    Then the new format is added into the format list of the related category
    When I click OK
    Then the new format should be properly applied
    When I repeat steps 2 to 7 several times
    Then the same results should occur each time
    When I enter a decimal into one cell and select the cell
    And I apply a customized format via the dialog
    Then the specific format should be properly applied
    When I repeat the entry and format application several times
    Then the same results should occur each time
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    And customized format codes should not be removed when performing undo
    When I save and close the file
    And I open the file
    Then the file should be saved properly

  Scenario: Apply and modify number format code using native characters
    Given a new spreadsheet is created
    When I enter a decimal into one cell and select the cell
    And I open the Format Cells dialog and activate the Numbers tab
    Then the Category should be General as default
    And the Format code field should be disabled
    When I change the category
    Then the category is changed
    And the default format in the format list is selected
    And the related format code displays in the Format code field
    When I enter a customized format code that displays numbers using native characters into the Format code field
    Then the customized format code is entered
    And the preview in the preview field should update properly
    When I ensure the customized format code is not duplicated with any pre-defined one and click Add
    Then the new format is added into the format list of the related category
    When I click OK
    Then the new format should be properly applied
    When I repeat steps 2 to 7 several times
    Then the same results should occur each time
    When I enter a decimal into one cell and select the cell
    And I apply a customized format via the dialog
    Then the specific format should be properly applied
    When I repeat the entry and format application several times
    Then the same results should occur each time
    When I undo several times and then redo several times
    Then undo and redo should perform properly
    And customized format codes should not be removed when performing undo
    When I save and close the file
    And I open the file
    Then the file should be saved properly
