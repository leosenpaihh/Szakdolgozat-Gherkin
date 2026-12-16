# Cluster: 24
# AI: OPENAI
# Tesztesetek száma: 6

# Source: AOOTest-386_Data_-_Validity_-_Criteria_-Text_length_-greater_than_or_equal_00065.html
Feature: Text Length Validity Criteria

  Background:
    Given a spreadsheet with a selected cell range

  Scenario: Validate text length criteria
    When I click on the menu 'Data - Validity' and select the Criteria tab
    And I select 'Text length' from 'Allow'
    And I select the 'Error Alert' tab, check 'Show error message when invalid values are entered'
    And I input some messages in 'Error message' and click OK
    Then the validity dialog is closed

    When I input 15 letters in the range and press 'Enter'
    Then there should be no message dialog

    When I input 10 letters in the range and press 'Enter'
    Then there should be no message dialog

    When I input 9 letters in the range and press 'Enter'
    Then a stop message dialog appears

    When I press 'Enter'
    Then the text I input is not accepted

    When I input a blank in the range and press 'Enter'
    Then a stop message dialog appears

    When I press 'Enter'
    Then the text I input is not accepted

# Source: AOOTest-387_Data_-_Validity_-_Criteria_-Time.html
Feature: Data Validity Criteria for Time Input

  Background:
    Given I have a spreadsheet application open

  Scenario: Validate time input criteria
    Given I select a cell range
    And I click on the menu 'Data - Validity'
    And I select the 'Criteria' tab
    When I select 'Time' from 'Allow'
    And I select the 'Error Alert' tab
    And I check 'Show error message when invalid values are entered'
    And I input some messages in 'Error message'
    And I click 'ok'
    Then the validity dialog is closed

    When I input '27:00' in the range
    And I press 'Enter'
    Then there is no message dialog

    When I input '21:00' in the range
    And I press 'Enter'
    Then there is no message dialog

    When I input 1.125 in the range
    And I press 'Enter'
    Then there is no message dialog

    When I input 0.875 in the range
    And I press 'Enter'
    Then there is no message dialog

    When I input '03:00:01' in the range
    And I press 'Enter'
    Then a stop message dialog appears

    When I press 'Enter'
    Then the time I input in the previous step is not accepted

    When I input '20:59:59' in the range
    And I press 'Enter'
    Then a stop message dialog appears

    When I press 'Enter'
    Then the time I input in the previous step is not accepted

    When I input 1.126 in the range
    And I press 'Enter'
    Then a stop message dialog appears

    When I press 'Enter'
    Then the number I input in the previous step is not accepted

    When I input 0.874 in the range
    And I press 'Enter'
    Then a stop message dialog appears

    When I press 'Enter'
    Then the number I input in the previous step is not accepted

    When I input letters in the range
    And I press 'Enter'
    Then a stop message dialog appears

    When I press 'Enter'
    Then the letters I input in the previous step is not accepted

    When I input 24:00 in the range
    And I press 'Enter'
    Then there is no message dialog

    When I input 12:00 in the range
    And I press 'Enter'
    Then a stop message dialog appears

    When I press 'Enter'
    Then the time I input in the previous step is not accepted

# Source: AOOTest-399_Support_1024ColumnsData_-_Validity_-_Criteria_-Date_-_greater_than.html
Feature: Validity of Date Criteria for Data Validation

  Background:
    Given a spreadsheet is open

  Scenario: Validate date entries in a specified range
    When a user selects a cell range and clicks menu 'Data - Validity'
    And the user selects the 'Criteria' tab
    And the user selects 'Date' from 'Allow'
    And the user selects 'Error Alert' tab
    And the user checks 'Show error message when invalid values are entered'
    And the user inputs some messages in 'Error message'
    And the user clicks ok
    Then the Validity dialog is closed

    When the user inputs '02/01/08' in the range
    And the user presses 'Enter'
    Then there should be no message dialog

    When the user inputs '01/02/08' in the range
    And the user presses 'Enter'
    Then there should be no message dialog

    When the user inputs '01/01/08' in the range
    And the user presses 'Enter'
    Then a stop message dialog appears

    When the user presses 'Enter'
    Then the date input is not accepted

    When the user inputs '12/31/07' in the range
    And the user presses 'Enter'
    Then a stop message dialog appears

    When the user presses 'Enter'
    Then the date input is not accepted

# Source: AOOTest-385_Data_-_Validity_-_Criteria_-Decimal_-_equal_00061.html
Feature: Data Validity Criteria for Decimal Values

  Background:
    Given a new spreadsheet is open
    And a cell range is selected

  Scenario: Validate decimal input for data validity
    When the user navigates to 'Data' -> 'Validity'
    And selects 'Decimal' from 'Allow'
    And checks 'Show error message when invalid values are entered' in 'Error Alert' tab
    And inputs a message in 'Error message'
    And clicks ok
    Then the validity dialog is closed

    When the user inputs 0.33333333 in the range
    And presses 'Enter'
    Then no message dialog appears

    When the user inputs '=1/3' in the range
    And presses 'Enter'
    Then no message dialog appears

    When the user inputs 0.3 in the range
    And presses 'Enter'
    Then a stop message dialog appears

    When the user presses 'Enter'
    Then the number input is not accepted

    When the user inputs 0.333333333 in the range
    And presses 'Enter'
    Then a stop message dialog appears

    When the user presses 'Enter'
    Then the number input is not accepted

    When the user inputs letters in the range
    And presses 'Enter'
    Then a stop message dialog appears

    When the user presses 'Enter'
    Then the letters input are not accepted

# Source: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html
Feature: Data Validity Criteria for Date Input

  Background:
    Given a cell range is selected
    And the menu 'Data - Validity' is clicked
    And the 'Criteria' tab is selected

  Scenario: Validate date inputs within specified range
    When 'Date' is selected from 'Allow'
    And the 'Error Alert' tab is selected
    And 'Show error message when invalid values are entered' is checked
    And some messages are input in 'Error message'
    And OK is clicked
    And '12/31/07' is input in the range
    Then no message dialog is displayed
    When '03/02/08' is input in the range
    Then no message dialog is displayed
    When '01/01/08' is input in the range
    Then a stop message dialog appears
    When Enter is pressed
    Then the date input is not accepted
    When '03/01/08' is input in the range
    Then a stop message dialog appears
    When Enter is pressed
    Then the date input is not accepted
    When '01/02/08' is input in the range
    Then a stop message dialog appears
    When Enter is pressed
    Then the date input is not accepted
    When '02/29/08' is input in the range
    Then a stop message dialog appears
    When Enter is pressed
    Then the date input is not accepted
    When some letters are input in the range
    Then a stop message dialog appears
    When Enter is pressed
    Then the text input is not accepted
    When a number between 39448 and 39508 (included) is input in the range
    Then a stop message dialog appears
    When Enter is pressed
    Then the number input is not accepted

# Source: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html
Feature: Whole Number Validity Criteria

  Background:
    Given a cell range is selected
    And the 'Data - Validity' menu is opened
    And the 'Criteria' tab is selected

  Scenario: Validate whole numbers less than or equal to 69
    When 'Whole Numbers' is selected from 'Allow'
    And the 'Error Alert' tab is selected
    And 'Show error message when invalid values are entered' is checked
    And a message is input in 'Error message'
    And 'OK' is clicked
    Then the validity dialog is closed

    When 99 is input in the range
    Then no message dialog is displayed

    When 100 is input in the range
    Then no message dialog is displayed

    When 101 is input in the range
    Then a stop message dialog appears
    And the number input is not accepted

    When 45.5 is input in the range
    Then a stop message dialog appears
    And the number input is not accepted

    When letters are input in the range
    Then a stop message dialog appears
    And the letters input are not accepted

