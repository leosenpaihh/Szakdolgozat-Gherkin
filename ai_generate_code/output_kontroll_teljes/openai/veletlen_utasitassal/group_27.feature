# Csoport: 27
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-709_Convert_table_to_text_in_text_document.html
# Teszt: AOOTest-684_AutoFit_-_Row.html
# Teszt: AOOTest-689_Convert_table_to_text.html
# Teszt: AOOTest-355_Data-Subtotals_Delete_Subtotals_on_different_subtotal_ranges_in_one_sheet.html

Feature: Table and Subtotals Operations in Document

  Background:
    Given an application is launched
    And a new document is created

  Scenario Outline: Convert table to text in a text document
    Given a new writer creates a table and inputs some data in it
    When the user selects menu Table->Convert->Table to Text
    Then the Convert Table to Text dialog pops up
    When the user chooses an option for separate text and clicks OK
    Then Convert Table to Text is successful

  Examples:
    | Test Case ID                              |
    | AOOTest-709_Convert_table_to_text        |
    | AOOTest-689_Convert_table_to_text        |

  Scenario: AutoFit row height adjustment
    Given a new text document is created
    And a table is created with varying data lengths in cells
    When the user changes the row height and selects menu Table->AutoFit->Optimal Row Height
    Then the row height is adjusted to match the contents of the cell
    When the user uses Undo/Redo
    Then the action is successful
    When the user changes some rows' heights and selects them
    When the user selects menu Table->AutoFit->Distribute Rows Equally
    Then the height of the selected rows is adjusted to match the height of the tallest row in the selection

  Scenario: Delete subtotals on different ranges
    Given a new spreadsheet document is created
    And more than one range of data is inserted in the sheet for subtotals
    When the user selects a cell range for calculating subtotals
    When the user clicks 'Data->Subtotals'
    Then the subtotal result is displayed in hierarchy according to the specified option
    When the user selects another cell range and does subtotal on it
    Then the subtotal result is displayed in hierarchy according to the specified option
    When the user repeats subtotal calculation for each data range
    When the user selects one range
    When the user uses the 'Delete' button on 'Subtotals' dialog to delete subtotal on this range
    Then the subtotal result is deleted correctly
    When the user uses the 'Delete' button on 'Subtotals' dialog to delete subtotal on each data range
    Then the subtotal result is deleted one by one and the layered button bar on the left side disappears at last
