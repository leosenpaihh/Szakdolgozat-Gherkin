# Csoport: 27
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html

Feature: Table and Subtotals Functionality in Text Documents and Spreadsheets

  Background:
    Given the application is launched
    And a new document is created

  Scenario: Convert table to text in a text document
    Given New a writer, create a table and input some data in it
    When Select menu Table-)Convert -)Table to Text
    Then Convert Table to Text dialog pops up
    When Choose an option for separate text, OK
    Then Convert Table to Text Successfully

  Scenario: AutoFit row height in a text document
    Given New a Text Document
    And Create a table, input some data in cells, make sure the string length is different
    When Change row height, select menu Table-)AutoFit-)Optimal Row Height
    Then The row height is adjusted to match the contents of the cell
    When Undo/Redo
    Then Successfully
    When Change some rows height and then select them
    When select menu Table-)AutoFit-)Distribute Rows Equally
    Then Adjusts the height of the selected rows to match the height of the tallest row in the selection

  Scenario: Convert table to text in another text document
    Given New a Text Document, create a table, and input some data in it
    When Select menu Table-)Convert -)Table to Text
    Then Convert Table to Text dialog pops up
    When Choose an option for separate text, OK
    Then Convert Table to Text Successfully
    When Undo/Redo
    Then Successfully

  Scenario: Delete subtotals on different ranges in one spreadsheet
    Given Create a new spreadsheet document
    And Insert more than one ranges of data in one sheet for Subtotals
    When Select a cell range that you want to calculate subtotals for
    Then The contents in the first row will be regarded as column labels
    When Click 'Data -) Subtotals'. And do subtotal on it
    Then The subtotal result is displayed in hierarchy according to the option specified
    When Select another cell range and do subtotal on it
    Then The subtotal result is displayed in hierarchy according to the option specified
    When Repeat step 2 to do subtotal on each data ranges
    When Select one range
    When Use 'Delete' button on 'Subtotals' dialog to delete subtotal on this range
    Then The subtotal result will be deleted correctly
    When Use 'Delete' button on 'Subtotals' dialog to delete subtotal on each data range
    Then The subtotal result will be deleted one by one
    And the layered button bar on left side will disappear at last
