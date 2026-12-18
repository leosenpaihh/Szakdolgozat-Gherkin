# Csoport: 197
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-357_Data-Subtotals_Function_Average.html
# Teszt: AOOTest-348_Sort_Options_Multiple_sort_no_data_overlap.html
# Teszt: AOOTest-1813_Text_background_color.html

Feature: Subtotals and Sorting Functionality

  Background:
    Given the application is launched

  Scenario: Calculate Subtotals with Average Function
    When a new spreadsheet document is created
    And data is inserted for subtotals with the following values:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    And the cell range for subtotals is selected
    And "Data" -> "Subtotals" is clicked
    Then the 'Subtotal' dialog appears
    And the group by combo box uses the first column label as its default value
    When the label of a column which contains numbers is selected
    And the check box for the column label to subtotal is selected
    And the function 'Average' is chosen
    And "OK" button is clicked
    Then the subtotal result is displayed in hierarchy
    And the cell containing the subtotal result is clicked
    Then a formula =SUBTOTAL(1,...) is shown in the formula bar

  Scenario: Sort Options with Multiple Sort without Data Overlap
    When a new spreadsheet document is created
    And some data is input into the document
    And the focus is set in the data range
    And "Data" -> "Sort" is clicked
    Then the sort dialog pops up
    When an item in the 'Sort by' list is selected and ascending order is chosen
    Then the data is sorted according to the setting
    And undo and redo operations are performed several times
    Then they work correctly
    When additional data is input into the same sheet
    And focus is set in the new data and "Data" -> "Sort" is clicked
    Then the sort dialog pops up
    When an item in the 'Sort by' list is selected and ascending order is chosen
    Then the data is sorted according to the setting
    And undo and redo operations are performed several times
    Then they work correctly
    When the sort dialog is opened to check its setting
    Then the latter created sort parameter overwrites the prior sort parameter
    When the document is saved and closed
    And the document is reopened
    Then the sort result and parameters are not lost

  Scenario: Check OOXML Support for Text Background Color
    Given the sample document is opened from the provided link in MS Word 2007
    When the document is opened in AOO
    Then it can be opened successfully
    When the character styles from both steps are checked
    Then the display in AOO is the same as in MS Word
