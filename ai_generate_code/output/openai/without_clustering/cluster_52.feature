# Cluster: 52
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-282_Extend_Text__Cell_Properties_Numbers_Date.html
Feature: Text cell properties modification for numbers and date

  Background:
    Given a new spreadsheet is created

  Scenario: Modify text cell properties for numbers and date
    When I input a number into one cell, then select the cell
    And I enter 'Format Cells' dialog and activate Numbers tab
    Then the category should be General as default
    When I change category to Date
    Then the category is changed, default date format is selected, and preview in preview field should update properly
    When I click OK button
    Then the default date format should be applied properly
    When I repeat the previous steps several times and select some other options in Format list
    Then the specific date format should be applied properly
    When I input a number into another cell, then repeat the previous steps
    Then the same result should be achieved
    When I select the two cells mentioned previously
    And I enter 'Format Cells' dialog and activate Numbers tab
    Then the category should be General, since the date formats of the two cells are different
    When I change category to Date, specify a format, and click OK button
    Then the specific date format should be applied to selected cells
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    And I open the file
    Then the file should be saved properly

# Source: AOOTest-286_Extend_Text__Cell_Properties_Numbers_Language.html
Feature: Extend Text Cell Properties Numbers Language

  Background:
    Given a new spreadsheet

  Scenario: Verify text cell properties can be applied/modified properly
    When I input a decimal into one cell
    Then a new spreadsheet is created
    And I select the cell
    When I enter 'Format Cells' dialog and activate Numbers tab
    Then the category should be General by default
    When I change the category
    Then the Language list is enabled, and default format is selected
    When I select an option from the Language list
    Then the language is changed, available formats in the format list should update, and default format is selected
    When I select an option from the format list
    Then the specific format is selected, and the preview in the preview field should update properly
    When I repeat steps 5 and 6 several times
    Then ditto
    When I repeat steps 4 to 7 several times
    Then ditto
    When I click the OK button
    Then the specific format should be applied properly
    When I repeat steps 2 to 9 several times
    Then ditto
    When I undo several times, then redo several times
    Then undo and redo should perform properly
    When I save and close the file
    Then the file should be saved properly
    When I open the file
    Then the file should be saved properly

# Source: AOOTest-288_Extend_Text__Cell_Properties_Numbers_Percent.html
Feature: Modify Text Cell Properties for Numbers Percent Format

  Background:
    Given a new spreadsheet is created

  Scenario: Apply and modify number percent formats
    When I input a decimal into one cell
    Then the cell should contain the decimal value

    When I enter the 'Format Cells' dialog and activate the Numbers tab
    Then the category should be General as default

    When I change the category to Percent
    Then the category should be changed

    And the default percent format should be selected
    And the preview field should update properly

    When I click the OK button
    Then the default percent format should be applied properly

    When I repeat the previous steps and select some other options in the Format list
    Then the specific percent format should be applied properly

    When I input a decimal into another cell and repeat the steps
    Then the specific percent format should be applied properly

    When I select the two cells mentioned in the previous steps
    Then both cells should be selected

    When I enter the 'Format Cells' dialog and activate the Numbers tab
    Then the category should be General since the percent formats of the two cells are different 

    When I change the category to Percent and specify a format, then click the OK button
    Then the specific percent format should be applied to the selected cells

    When I undo several times
    Then the changes should be undone properly

    When I redo several times
    Then the changes should be redone properly

    When I save and close the file
    Then the file should be saved properly

    When I open the file
    Then the file should be opened properly

