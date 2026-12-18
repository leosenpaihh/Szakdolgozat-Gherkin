# Csoport: 45
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-358_Data-Subtotals_Function_Countnumbers_only.html
# Teszt: AOOTest-402_FunctionDirectly_input_value_into_shrink_window_00089.html
# Teszt: AOOTest-319_CoreFunctionData_-Filter_-Advance_Filter_Case_sensitive.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: Data Operations and Validity Checks

  Background:
    Given the application is launched successfully
    And a new spreadsheet document is created successfully

  Scenario: Count numbers only for subtotals
    When I insert data for subtotals
      | Level | Code | No | Team Name |
      | BS    | 20   | 4  | B Elle    |
      | BS    | 20   | 6  | C Sweet   |
      | BS    | 20   | 2  | A Chcomic  |
      | CS    | 30   | 5  | A Ally    |
      | MS    | 10   | 1  | A Joker   |
      | MS    | 10   | 3  | B Kevin   |
    And I select the cell range to calculate subtotals
    And I click 'Data -) Subtotals'
    Then the 'Subtotal' dialog appears
    And I select a column label to group the data
    And I select check boxes for the columns to subtotal
    And I select the function 'Count(numbers only)'
    And I click 'OK' button
    Then the subtotal result is displayed in hierarchy
    And I click the cell with the subtotal result
    Then a formula =SUBTOTAL(2,...) is shown in the formula bar

  Scenario: Directly input value into shrink window
    When I click 'Data -) Validity...'
    Then the 'Validity' dialog pops up
    And I switch to 'Criteria' tab
    And I select 'Cell range' from 'Allow' and click 'Shrink' button
    Then the shrink window pops up
    When I directly input a legal value into the shrink window
    And I click 'Shrink' button
    Then the shrink window closes and switches back to 'Validity' dialog
    And I click 'OK' button in 'Validity' dialog
    When I input a legal character into the cell
    Then the criteria work normally

  Scenario: Advance filter case sensitive
    When I open the sample file
    And I copy the column headers of the sheet ranges to be filtered
    And I enter the criteria for the filter
    And I select the records to be filtered
    And I click 'Manipulate -) Filter -) Advance Filter'
    Then the 'Advance Filter' dialog appears
    And I select the cell range that defines the filter conditions
    And I click the 'more' button and check 'Case sensitive'
    And I click 'OK' button
    Then only records that comply with the filter conditions are displayed

  Scenario: Whole numbers less than or equal to a specified value
    When I select a cell range and click menu 'Data -) Validity', then select Criteria tab
    And I select 'Whole Numbers' from 'Allow'
    And I select 'Error Alert' tab and check 'Show error message when invalid values are entered'
    And I input some messages in 'Error message' and click 'OK'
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
