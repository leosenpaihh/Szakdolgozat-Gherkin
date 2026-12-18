# Cluster: 71
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Data Validity

  Scenario: Validity Time Rule with Input Help and Warning Alert
    Given the application is launched and a new spreadsheet document is created
    When the user selects cells and opens the Validity dialog
    And the user sets the Allow field to Time with Data greater than or equal to 8:00
    And the user configures Input Help with title "Time" and tip "greater than or equal to 8:00" and enables show input help
    And the user sets the Error Alert action to Warning with title and error message and enables show error message
    And the user clicks OK and selects another cell
    Then the title and text of help is displayed in a yellow tip box when the cell is selected
    When the user inputs "7:30" into the cell
    Then the Warning message box appears
    When the user clicks OK
    Then the input is accepted
    When the user inputs "6:00" into the cell
    Then the Warning message box appears
    When the user clicks Cancel
    Then the input is rejected
    When the user inputs "8:00" into the cell
    Then the input is accepted

  Scenario: Validity Text Length Rule with Input Help and Information Alert
    Given a new spreadsheet document is created
    When the user selects a cell between row 32001 and row 65536 and opens the Validity dialog
    And the user sets the Allow field to Text Length with Data less than 10
    And the user configures Input Help with title and tip and enables show input help
    And the user sets the Error Alert action to Information with title and error message and enables show error message
    And the user clicks OK
    Then the title and text of the help is displayed in a yellow tip box
    When the user clicks another cell
    Then the tip disappears
    When the user clicks the cell that defines the validity rule again
    Then the title and text of the help is displayed in a yellow tip box
    When the user inputs a string with length greater than 10 into the cell
    Then the Information message box appears
    When the user clicks OK
    Then the input is accepted
    When the user inputs "hijklmnopqrst" into the cell
    Then the Information message box appears
    When the user clicks Cancel
    Then the input is canceled
    When the user inputs a string with length less than 10 into the same cell
    Then the input is accepted
    When the user inputs the number "10" into the same cell
    Then the input is accepted