# Cluster: 7
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Data Subtotals Functionality

  Background:
    Given the application is launched
    And a new spreadsheet document is created
    And some data is inserted for Subtotals
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | CS    | 10   | 3  | B Kevin   |

  Scenario: Calculate subtotals for no column selected
    Given the cell range to calculate subtotals is selected
    When 'Data' menu is clicked and 'Subtotals' is selected
    Then the 'Subtotal' dialog appears and the first column label is the default in the 'Group by' combo box
    And no check box is checked in 'Calculate subtotals for'
    When 'OK' button is clicked
    Then there are no subtotal results and data is sorted according to the selected column
    When Ctrl_Z is pressed
    Then it works successfully
    When the steps to select data are repeated
    And the 'Pre-sort area according to groups' check box on 'Options' tab page is unchecked
    When 'OK' button is clicked
    Then there are no subtotal results and data is not sorted

  Scenario: Options - Do not sort
    Given the cell range to calculate subtotals is selected
    When 'Data' menu is clicked and 'Subtotals' is selected
    Then the 'Subtotal' dialog appears and the first column label is the default in the 'Group by' combo box
    When a column label is selected in the 'Group by' combo box
    And a check box is selected in 'Calculate subtotals for'
    And the function 'Sum' is selected in the 'Use function' box
    When the 'Options' tab page is opened
    And the 'pre-sort area according to groups' check box is unchecked
    When 'OK' button is clicked
    Then the subtotal result is displayed correctly and the data is only grouped, not sorted