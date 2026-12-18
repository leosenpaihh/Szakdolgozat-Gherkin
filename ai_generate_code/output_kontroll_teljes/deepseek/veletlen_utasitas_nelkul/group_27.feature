# Csoport: 27
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html

Feature: Table and Subtotal Operations

  Scenario: Convert table to text in text document
    Given a new writer document is created
    And a table is created and some data is input in it
    When the user selects menu Table - Convert - Table to Text
    Then the Convert Table to Text dialog pops up
    When the user chooses an option for separating text and clicks OK
    Then the table is converted to text successfully
    And the operation can be undone and redone successfully

  Scenario: AutoFit row height in text document
    Given a new text document is created
    And a table is created with some data in cells with different string lengths
    When the user changes row height and selects menu Table - AutoFit - Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    And the operation can be undone and redone successfully
    When the user changes some rows height and selects them
    And the user selects menu Table - AutoFit - Distribute Rows Equally
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection

  Scenario: Convert table to text with undo and redo
    Given a new text document is created
    And a table is created and some data is input in it
    When the user selects menu Table - Convert - Table to Text
    Then the Convert Table to Text dialog pops up
    When the user chooses an option for separating text and clicks OK
    Then the table is converted to text successfully
    And the operation can be undone and redone successfully

  Scenario: Delete subtotals on different subtotal ranges in one sheet
    Given the application is launched
    And a new spreadsheet document is created
    And more than one range of data is inserted in one sheet for subtotals
    When the user selects a cell range to calculate subtotals for
    And the user clicks Data - Subtotals and performs subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When the user selects another cell range and performs subtotal on it
    Then the subtotal result is displayed in hierarchy according to the option specified
    When the user repeats performing subtotal on each data range
    And the user selects one range
    And the user uses the Delete button on the Subtotals dialog to delete subtotal on this range
    Then the subtotal result is deleted correctly
    When the user uses the Delete button on the Subtotals dialog to delete subtotal on each data range
    Then the subtotal results are deleted one by one
    And the layered button bar on the left side disappears at last
