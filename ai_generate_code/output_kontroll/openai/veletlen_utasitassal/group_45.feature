# Csoport: 45
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Spreadsheet Functionality Tests

  Background:
    Given the application is launched successfully
    And a new spreadsheet document is created successfully

  Scenario Outline: Count numbers only for subtotals
    Given the following data is inserted for subtotals:
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    When I select the cell range to calculate subtotals
    And I click 'Data -) Subtotals'
    Then the 'Subtotal' dialog appears
    And the 'Group by' combo box uses the first column label as its default value
    When I select a column label in the 'Group by' combo box
    And I select the checkbox for the column labels to subtotal
    And I select 'Count(numbers only)' in the 'Use function' box
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy
    When I click the cell that contains the result of subtotal
    Then a formula =SUBTOTAL(2,...) is shown in the formula bar

  Scenario Outline: Directly input value into shrink window
    When I click 'Data -) Validity...'
    Then the 'Validity' dialog pops up
    When I switch to the 'Criteria' tab
    And I select 'Cell range' from 'Allow' 
    And I click 'Shrink' button
    Then the shrink window pops up
    When I directly input legal value into the shrink window
    And I click 'Shrink' button
    Then the shrink window closes and switches back to the 'Validity' dialog
    When I click 'OK' button in the 'Validity' dialog
    And I input legal character into cell
    Then the criteria works normally

  Scenario Outline: Advanced filter case sensitive
    Given I open the sample file
    When I copy the column headers to an empty area
    And I enter the criteria for the filter
    And I select the records to be filtered
    And I click 'Manipulate -) Filter -) Advanced Filter'
    Then the 'Advanced Filter' dialog appears
    When I select the cell range that defines the filter conditions
    And I check the box 'Case sensitive'
    And I click 'OK' button
    Then only the records that comply with the filter conditions are displayed

  Scenario Outline: Validity criteria for whole numbers less than or equal
    When I select a cell range and click 'Data -) Validity', select Criteria tab
    And I select 'Whole Numbers' from 'Allow'
    And I select 'Error Alert' tab
    And I check 'Show error message when invalid values are entered'
    And I input messages in 'Error message'
    And I click 'OK'
    Then the Validity dialog is closed
    When I input 99 in the range and press 'Enter'
    Then no message dialog appears
    When I input 100 in the range and press 'Enter'
    Then no message dialog appears
    When I input 101 in the range and press 'Enter'
    Then a stop message dialog appears
    And the number I input is not accepted
    When I input 45.5 in the range and press 'Enter'
    Then a stop message dialog appears
    And the number I input is not accepted
    When I input letters in the range and press 'Enter'
    Then a stop message dialog appears
    And the letters I input are not accepted
