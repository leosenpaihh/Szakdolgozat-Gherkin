# Cluster: 24
# AI: GEMINI
# Tesztesetek száma: 6

# Source: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
Feature: Data Validity Text Length Constraint

  Background:
    Given a new spreadsheet
    And a cell range is selected
    And the Data Validity dialog is opened to the Criteria tab
    And 'Text length' is selected from the 'Allow' dropdown
    And the Error Alert tab is selected
    And 'Show error message when invalid values are entered' is checked
    And an error message is provided
    And the dialog is closed by clicking OK

  Scenario: Validate text length constraint greater than or equal to 65
    When 15 letters are input in the range
    And Enter is pressed
    Then no error message dialog appears
    When 10 letters are input in the range
    And Enter is pressed
    Then no error message dialog appears
    When 9 letters are input in the range
    And Enter is pressed
    Then a stop message dialog appears
    And the input is not accepted
    When a blank space is input in the range
    And Enter is pressed
    Then a stop message dialog appears
    And the input is not accepted

# Source: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
Feature: Data Validity Criteria Time

Scenario: Verify Data Validity Criteria for Time
Given a new spreadsheet is created
And a cell range is selected
When the user clicks menu Data and selects Validity
And selects the Criteria tab
And selects Time from Allow
And selects the Error Alert tab
And checks Show error message when invalid values are entered
And inputs a message in Error message
And clicks OK
Then the Validity dialog is closed

Scenario Outline: Validate time inputs
When the user inputs <input_value> in the range
And presses Enter
Then <result>

Examples:
| input_value | result |
| 27:00 | No message dialog |
| 21:00 | No message dialog |
| 1.125 | No message dialog |
| 0.875 | No message dialog |
| 03:00:01 | A stop message dialog appears |
| 20:59:59 | A stop message dialog appears |
| 1.126 | A stop message dialog appears |
| 0.874 | A stop message dialog appears |
| letters | A stop message dialog appears |
| 24:00 | No message dialog |
| 12:00 | A stop message dialog appears |

# Source: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
Feature: Support 1024 Columns Data - Validity - Criteria - Date - greater than

  Background:
    Given a new spreadsheet
    And I select a cell range
    And I open the Data Validity dialog

  Scenario: Validate greater than date criteria
    Given I select Date from Allow
    And I select the Error Alert tab
    And I check Show error message when invalid values are entered
    And I input error messages
    When I click OK
    Then the Validity dialog is closed
    And I input 02/01/08 in the range and press Enter
    Then no message dialog appears
    And I input 01/02/08 in the range and press Enter
    Then no message dialog appears
    And I input 01/01/08 in the range and press Enter
    Then a stop message dialog appears
    When I press Enter
    Then the date input is not accepted
    And I input 12/31/07 in the range and press Enter
    Then a stop message dialog appears
    When I press Enter
    Then the date input is not accepted

# Source: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
Feature: Data Validity Decimal Criteria

Background:
Given a new spreadsheet
And a cell range is selected
And the menu Data is opened
And Validity is selected
And the Criteria tab is selected

Scenario: Validate Decimal criteria with specific values
When Decimal is selected from Allow
And the Error Alert tab is selected
And Show error message when invalid values are entered is checked
And an error message is input
And the dialog is closed
And 0.33333333 is input in the range
And Enter is pressed
Then no message dialog is displayed
And =1/3 is input in the range
And Enter is pressed
Then no message dialog is displayed
And 0.3 is input in the range
And Enter is pressed
Then a stop message dialog appears
And Enter is pressed
Then the number is not accepted
And 0.333333333 is input in the range
And Enter is pressed
Then a stop message dialog appears
And Enter is pressed
Then the number is not accepted
And letters are input in the range
And Enter is pressed
Then a stop message dialog appears
And Enter is pressed
Then the input is not accepted

# Source: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
Feature: Data Validity Date Criteria Not Between

Background:
Given a new spreadsheet is open
And a cell range is selected
And the Data Validity dialog is opened with Criteria set to Date and 'not between'
And the Error Alert tab is configured to show a custom error message

Scenario: Verify Date criteria not between validation
When the user inputs '12/31/07' into the cell range
Then no error message dialog appears
When the user inputs '03/02/08' into the cell range
Then no error message dialog appears
When the user inputs '01/01/08' into the cell range
Then a stop message dialog appears
And the date is not accepted
When the user inputs '03/01/08' into the cell range
Then a stop message dialog appears
And the date is not accepted
When the user inputs '01/02/08' into the cell range
Then a stop message dialog appears
And the date is not accepted
When the user inputs '02/29/08' into the cell range
Then a stop message dialog appears
And the date is not accepted
When the user inputs letters into the cell range
Then a stop message dialog appears
And the input is not accepted
When the user inputs a number between 39448 and 39508 into the cell range
Then a stop message dialog appears
And the input is not accepted

# Source: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html
Feature: Data Validity Criteria Whole Numbers less than or equal to 100

Background:
Given a cell range is selected
And the Data Validity dialog is opened to the Criteria tab
And Whole Numbers is selected from Allow
And the Error Alert tab is selected
And Show error message when invalid values are entered is checked
And an error message is provided
And the dialog is closed

Scenario Outline: Validate whole numbers less than or equal to 100
When I input <input_value> in the range and press Enter
Then the result should be <expected_result>

Examples:
| input_value | expected_result |
| 99 | No message dialog |
| 100 | No message dialog |
| 101 | A stop message dialog appears |
| 45.5 | A stop message dialog appears |
| letters | A stop message dialog appears |

