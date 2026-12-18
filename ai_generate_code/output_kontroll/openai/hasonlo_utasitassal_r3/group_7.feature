# Csoport: 7
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-354_Data-Subtotals_Calculate_subtotals_for_No_column_selected.html
# Teszt: AOOTest-369_Data-Subtotals_Options_Sort-Do_not_sort.html

Feature: Data Subtotals Calculation

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And some data is inserted for subtotals with the following reference:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | MS    | 30   | 5  | A Ally    |
      | CS    | 10   | 1  | A Joker   |
      | CS    | 10   | 3  | B Kevin   |

  Scenario Outline: Calculate subtotals with no column selected
    When the cell range is selected for calculating subtotals
    And "Data -> Subtotals" is clicked
    Then the 'Subtotal' dialog appears with the current tab page as '1st Group'
    And the 'Group by' combo box uses the first column label as its default value
    And no check box is checked in 'Calculate subtotals for'
    When "OK" button is clicked
    Then there are no subtotal results
    And the data is sorted according to the values in the column of which label is selected in the combo box 'Group by'
    When Ctrl_Z is pressed to undo
    Then it works successfully
    
    Examples:
      | Dummy Column |
      | No           |

  Scenario Outline: Options does not sort
    When the cell range is selected for calculating subtotals
    And "Data -> Subtotals" is clicked
    Then the 'Subtotal' dialog appears with the current tab page as '1st Group'
    When a column label is selected in the 'Group by' combo box
    And a check box is selected in 'Calculate subtotals for'
    And 'Sum' is selected in the 'Use function' box
    And shift to tab page 'Options'
    Then the tab page 'Options' appears
    And the check box 'pre-sort area according to groups' is unchecked
    When "OK" button is clicked
    Then the subtotal result is displayed correctly
    And the data is grouped but not sorted

    Examples:
      | Dummy Column |
      | No           |
