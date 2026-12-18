# Csoport: 27
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html

Feature: Table and Subtotal Operations

  Scenario: Convert table to text in text document
    Given a new writer document is created
    And a table with some data is inserted
    When the user selects menu Table - Convert - Table to Text
    Then the Convert Table to Text dialog pops up
    When the user chooses an option for separating text and confirms
    Then the table is converted to text successfully

  Scenario: AutoFit row height in text document
    Given a new text document is created
    And a table with data of different string lengths is inserted
    When the user changes row height and selects menu Table - AutoFit - Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    When the user performs undo and redo
    Then the operation succeeds
    When the user changes some rows height and selects them
    And selects menu Table - AutoFit - Distribute Rows Equally
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection

  Scenario: Convert table to text with undo and redo
    Given a new text document is created
    And a table with some data is inserted
    When the user selects menu Table - Convert - Table to Text
    Then the Convert Table to Text dialog pops up
    When the user chooses an option for separating text and confirms
    Then the table is converted to text successfully
    When the user performs undo and redo
    Then the operation succeeds

  Scenario: Delete subtotals on different subtotal ranges in one sheet
    Given the application is launched
    And a new spreadsheet document is created
    And more than one range of data is inserted in one sheet for subtotals
    When the user selects a cell range and clicks Data - Subtotals to calculate subtotals
    Then the subtotal result is displayed in hierarchy according to the specified option
    When the user selects another cell range and calculates subtotals
    Then the subtotal result is displayed in hierarchy according to the specified option
    When the user repeats the subtotal calculation on each data range
    And selects one range
    And uses the Delete button on the Subtotals dialog to delete subtotal on this range
    Then the subtotal result is deleted correctly
    When the user uses the Delete button on the Subtotals dialog to delete subtotal on each data range
    Then the subtotal results are deleted one by one
    And the layered button bar on the left side disappears at last
