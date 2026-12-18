# Cluster: 71
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Data Validity in Spreadsheet

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario Outline: Validating time entry in a cell
    Given the user selects the cells for which a validity rule will be defined
    When the user clicks 'Data -) Validity'
    Then the 'Validity' dialog appears
    When the user clicks the 'Criteria' tab page
    And the user clicks the 'Allow' field and selects 'Time'
    And the user clicks 'Data' combo box and selects 'greater than or equal to'
    And the user inputs '<TimeValue>' in the 'Value' input field
    And the user clicks 'Input Help' tab page
    And the user enters the title 'Time'
    And the user enters the text of the tip 'greater than or equal to <TimeValue>'
    And the user clicks 'Show input help when cell is selected'
    And the user clicks 'Error Alert' tab page
    And the user clicks 'Action' combo box and selects 'Warning'
    And the user enters the title and the error message
    And the user clicks 'Show error message when invalid values are entered'
    And the user clicks 'OK' button
    When the user selects a cell that defines the validity rule
    Then the title and the text of help are displayed in a yellow tip box
    When the user inputs '<InvalidTimeValue>' in the cell
    Then the 'Warning' message box appears
    When the user clicks '<ActionButton>'
    Then the input is <InputResult>

  Examples:
    | TimeValue | InvalidTimeValue | ActionButton | InputResult   |
    | 8:00      | 7:30            | OK           | accepted      |
    | 8:00      | 6:00            | Cancel       | rejected      |
    | 8:00      | 8:00            | OK           | accepted      |

  Scenario Outline: Validating text length in a cell
    Given the user selects a cell between row 32001 and row 65536
    When the user clicks 'Data -) Validity'
    Then the 'Validity' dialog appears
    When the user clicks the 'Criteria' tab page
    And the user clicks the 'Allow' field and selects 'Text Length'
    And the user clicks 'Data' combo box and selects 'less than'
    And the user inputs '<MaxLength>' in the 'Value' input field
    And the user clicks 'Input Help' tab page
    And the user enters the title and the text of the tip
    And the user clicks 'Show input help when cell is selected'
    And the user clicks 'Error Alert' tab page
    And the user clicks 'Action' combo box and selects 'Information'
    And the user enters the title and the error message
    And the user clicks 'Show error message when invalid values are entered'
    And the user clicks 'OK' button
    When the user selects a different cell
    Then the tip disappears
    When the user clicks the cell that defines the validity rule again
    Then the title and the text of the help are displayed in a yellow tip box
    When the user inputs '<TestString>' in the cell
    Then the 'Information' message box appears
    When the user clicks '<TestAction>'
    Then the input is <TestResult>

  Examples:
    | MaxLength | TestString         | TestAction | TestResult   |
    | 10        | aaaaaaaaab        | OK         | accepted      |
    | 10        | hijklmnopqrst     | Cancel     | canceled      |
    | 10        | aaaa              | OK         | accepted      |
    | 10        | 10                | OK         | accepted      |