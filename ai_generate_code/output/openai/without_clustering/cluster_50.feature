# Cluster: 50
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
Feature: Text Cell Properties Number Format Code Color

  Background:
    Given a new spreadsheet

  Scenario: Verify text cell properties can be applied/modified for number format code
    When I enter a decimal into one cell
    And I select the cell
    And I enter the 'Format Cells' dialog and activate the Numbers tab
    Then the category should be General as default
    And the format code field is disabled
    When I change the category
    Then the category is changed
    And the default format in format list is selected
    And the related format code displays in format code field
    When I enter my format code including specific colors into format code field
    Then the customized format code is entered
    And the preview in preview field should update properly
    When I ensure the customized format code is not duplicated with any pre-defined one
    And I click the Add button
    Then the new format is added into the format list of related category
    When I click the OK button
    Then the new format should be properly applied
    When I repeat steps 2 to 7 several times
    Then the same results should occur
    When I enter a decimal into one cell again
    And I select the cell
    And I apply a customized format via dialog
    Then the specific format should be properly applied
    When I repeat steps 9 and 10 several times
    Then the same results should occur
    When I undo several times
    And I redo several times
    Then undo and redo should perform properly
    And customized format codes should not be removed when performing undo
    When I save and close the file
    And I open the file
    Then the file should be saved properly

# Source: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
Feature: Extend Text Cell Properties with Number Format Codes

  Background:
    Given a new spreadsheet is created

  Scenario: Applying and modifying number format codes
    When I enter a decimal into one cell, then select the cell
    And I enter 'Format Cells' dialog and activate Numbers tab
    Then the category should be General as default, and Format code field is disabled

    When I change category
    Then the category is changed, default format in format list is selected, and related format code displays in Format code field

    When I enter my format code (using #/0/?) into Format code field
    Then the customized format code is entered, and preview in preview field should update properly

    When I make sure the customized format code is not duplicated with any pre-defined one, and click Add button
    Then a new format is added into the format list of related category

    When I click OK button
    Then the new format should be properly applied

    When I repeat steps 2 to 7 several times
    Then ditto

    When I enter a decimal into one cell, then select the cell
    And I apply a customized format via dialog
    Then specific format should be properly applied

    When I repeat steps 9 and 10 several times
    Then ditto

    When I undo several times, then redo several times
    Then undo and redo should perform properly, and customized format codes should not be removed when performing undo

    When I save and close the file
    And I open the file
    Then the file should be saved properly

# Source: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html
Feature: Extend Text Cell Properties Number Format Code Using Native Characters

  Background:
    Given a new spreadsheet is created

  Scenario: Apply and modify number format codes with native characters
    When enter a decimal into one cell, then select the cell
    And enter 'Format Cells' dialog and active Numbers tab
    Then category should be General as default, and format code field is disabled
    When change category
    Then category is changed, default format in format list is selected, and related format code displays in format code field
    When enter your format code (display number using native characters) into format code field
    Then customized format code is entered, and preview in preview field should update properly
    When make sure the customized format code is not duplicated with any pre-defined one, and click Add button
    Then new format is added into format list of related category
    When click OK button
    Then new format should be properly applied
    When repeat steps 2 to 7 several times
    Then ditto
    When enter a decimal into one cell, then select the cell
    And apply a customized format via dialog
    Then specific format should be properly applied
    When repeat steps 9 and 10 several times
    Then ditto
    When undo several times, then redo several times
    Then undo and redo should perform properly. Customized format codes should not be removed when perform undo
    When save and close file
    And open the file
    Then file should be saved properly

