# Cluster: 24
# AI: DEEPSEEK
# Tesztesetek száma: 6

# Source: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
Feature: Data Validity Criteria Text Length Greater Than Or Equal

Scenario: Validate text length criteria with greater than or equal condition
  Given a new spreadsheet is created
  And a cell range is selected
  When the menu "Data -) Validity" is clicked
  And the Criteria tab is selected
  And "Text length" is selected from the "Allow" dropdown
  And the "Error Alert" tab is selected
  And "Show error message when invalid values are entered" is checked
  And error messages are entered in the "Error message" field
  And OK is clicked
  Then the Validity dialog is closed
  When 15 letters are input in the range and Enter is pressed
  Then no message dialog appears
  When 10 letters are input in the range and Enter is pressed
  Then no message dialog appears
  When 9 letters are input in the range and Enter is pressed
  Then a stop message dialog appears
  When Enter is pressed
  Then the text input in step 6 is not accepted
  When a blank is input in the range and Enter is pressed
  Then a stop message dialog appears
  When Enter is pressed
  Then the text input in step 8 is not accepted

# Source: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
Feature: Data Validity Time Criteria

Scenario: Validate time criteria with error alert enabled
  Given a spreadsheet is open
  And a cell range is selected
  When the menu "Data -) Validity" is clicked
  And the "Criteria" tab is selected
  And "Time" is selected from the "Allow" dropdown
  And the "Error Alert" tab is selected
  And "Show error message when invalid values are entered" is checked
  And some messages are entered in the "Error message" field
  And OK is clicked
  Then the Validity dialog is closed

Scenario Outline: Validate time input values in the selected range
  Given the validity criteria is set to "Time" with error alert enabled
  When "<value>" is entered in the range
  And Enter is pressed
  Then <expected_result>

  Examples:
    | value    | expected_result                                      |
    | 27:00    | no message dialog appears                            |
    | 21:00    | no message dialog appears                            |
    | 1.125    | no message dialog appears                            |
    | 0.875    | no message dialog appears                            |
    | 03:00:01 | a stop message dialog appears                        |
    | 20:59:59 | a stop message dialog appears                        |
    | 1.126    | a stop message dialog appears                        |
    | 0.874    | a stop message dialog appears                        |
    | letters  | a stop message dialog appears                        |
    | 24:00    | no message dialog appears                            |
    | 12:00    | a stop message dialog appears                        |

Scenario: Dismiss error dialog for invalid time entry
  Given the validity criteria is set to "Time" with error alert enabled
  When "03:00:01" is entered in the range
  And Enter is pressed
  And a stop message dialog appears
  And Enter is pressed
  Then the time input is not accepted

Scenario: Dismiss error dialog for invalid time boundary entry
  Given the validity criteria is set to "Time" with error alert enabled
  When "20:59:59" is entered in the range
  And Enter is pressed
  And a stop message dialog appears
  And Enter is pressed
  Then the time input is not accepted

Scenario: Dismiss error dialog for invalid number entry above range
  Given the validity criteria is set to "Time" with error alert enabled
  When "1.126" is entered in the range
  And Enter is pressed
  And a stop message dialog appears
  And Enter is pressed
  Then the number input is not accepted

Scenario: Dismiss error dialog for invalid number entry below range
  Given the validity criteria is set to "Time" with error alert enabled
  When "0.874" is entered in the range
  And Enter is pressed
  And a stop message dialog appears
  And Enter is pressed
  Then the number input is not accepted

Scenario: Dismiss error dialog for letters entry
  Given the validity criteria is set to "Time" with error alert enabled
  When letters are entered in the range
  And Enter is pressed
  And a stop message dialog appears
  And Enter is pressed
  Then the letters input is not accepted

Scenario: Dismiss error dialog for out of range time entry
  Given the validity criteria is set to "Time" with error alert enabled
  When "12:00" is entered in the range
  And Enter is pressed
  And a stop message dialog appears
  And Enter is pressed
  Then the time input is not accepted

# Source: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
Feature: Support 1024 Columns Data - Validity - Criteria - Date - greater than

Scenario: Validate date criteria with greater than condition
Given New a sc , select a cell range and click menu 'Data -) Validity', select Criteria tab
When select 'Date' from 'Allow'
And select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message' , click ok
Then Validity dialog is closed
When Input '02/01/08' in the range, press 'Enter'
Then No message dialog
When Input '01/02/08' in the range, press 'Enter'
Then No message dialog
When Input '01/01/08' in the range, press 'Enter'
Then A stop message dialog appears
When Press 'Enter'
Then The date you input in step 6 is not accepted
When Input '12/31/07' in the range, press 'Enter'
Then A stop message dialog appears
When Press 'Enter'
Then The date you input in step 8 is not accepted

# Source: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
Feature: Data Validity Criteria Decimal equal validation

Scenario: Validate decimal criteria with error alert for invalid values
Given a spreadsheet is open
When I select a cell range and click menu "Data - Validity"
And I select the Criteria tab
And I select "Decimal" from "Allow"
And I select the "Error Alert" tab
And I check "Show error message when invalid values are entered"
And I input some messages in "Error message"
And I click ok
Then the Validity dialog is closed
When I input 0.33333333 in the range and press "Enter"
Then no message dialog appears
When I input "=1/3" in the range and press "Enter"
Then no message dialog appears
When I input 0.3 in the range and press "Enter"
Then a stop message dialog appears
When I press "Enter"
Then the number input in step 6 is not accepted
When I input 0.333333333 in the range and press "Enter"
Then a stop message dialog appears
When I press "Enter"
Then the number input in step 8 is not accepted
When I input letters in the range and press "Enter"
Then a stop message dialog appears
When I press "Enter"
Then the letters input in step 10 is not accepted

# Source: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
Feature: Data Validity Criteria Date not between

  Scenario: Validate date criteria with not between rule
    Given New a sc, select a cell range and click menu 'Data -) Validity', select Criteria tab
    When select 'Date' from 'Allow'
    And select 'Error Alert' tab, check 'Show error message when invalid values are entered', input some messages in 'Error message', click ok
    Then Validity dialog is closed
    When Input '12/31/07' in the range, press 'Enter'
    Then No message dialog
    When Input '03/02/08' in the range, press 'Enter'
    Then No message dialog
    When Input '01/01/08' in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 6 is not accepted
    When Input '03/01/08' in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 8 is not accepted
    When Input '01/02/08' in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 10 is not accepted
    When Input '02/29/08' in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The date you input in step 12 is not accepted
    When Input some letters in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The text you input in step 14 is not accepted
    When Input number between 39448 and 39508 (included) in the range, press 'Enter'
    Then A stop message dialog appears
    When Press 'Enter'
    Then The number you input in step 16 is not accepted
    And Manual
    And Importance:

# Source: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html
Feature: Data Validity Criteria for Whole Numbers

  Scenario: Validating whole numbers with less than or equal criteria
    Given a new spreadsheet is created
    When a cell range is selected and the menu "Data -) Validity" is clicked
    And the Criteria tab is selected
    And "Whole Numbers" is selected from "Allow"
    And the "Error Alert" tab is selected
    And "Show error message when invalid values are entered" is checked
    And some messages are input in "Error message"
    And OK is clicked
    Then the Validity dialog is closed
    When 99 is input in the range and "Enter" is pressed
    Then no message dialog appears
    When 100 is input in the range and "Enter" is pressed
    Then no message dialog appears
    When 101 is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the number input in step 6 is not accepted
    When 45.5 is input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the number input in step 8 is not accepted
    When letters are input in the range and "Enter" is pressed
    Then a stop message dialog appears
    When "Enter" is pressed
    Then the letters input in step 10 are not accepted

