# Csoport: 71
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html

Feature: Data Validity Rules in Spreadsheet

  Background:
    Given the user has launched the application and created a new spreadsheet document

  Scenario Outline: Set validity rule for time
    Given the user selects the cells for which to define a new validity rule
    When the user clicks 'Data -) Validity'
    Then the 'Validity' dialog appears
    When the user clicks the 'Criteria' tab page
    And the user clicks the 'Allow' field and selects 'Time'
    And the user clicks 'Data' combo box and selects 'greater than or equal to'
    And the user inputs '<time_value>' to 'Value' input field
    And the user clicks 'Input Help' tab page
    And the user enters the title 'Time'
    And the user enters the text of the tip 'greater than or equal to <time_value>'
    And the user clicks 'Show input help when cell is selected'
    And the user clicks 'Error Alert' tab page
    And the user clicks 'Action' combo box and selects 'Warning'
    And the user enters the title and the error message
    And the user clicks 'Show error message when invalid values are entered'
    And the user clicks 'OK' button
    And the user clicks another cell
    And the user clicks the cell that defines validity rule
    Then the title and the text of help is displayed in a yellow tip box
    When the user inputs '<invalid_time_value_1>' in the cell
    Then the 'Warning' message box appears
    When the user clicks the button 'OK'
    Then the input is accepted
    When the user inputs '<invalid_time_value_2>' in the cell
    Then the 'Warning' message box appears
    When the user clicks the button 'Cancel'
    Then the input is rejected
    When the user inputs '<valid_time_value>' in the cell
    Then the input is accepted
  
  Examples:
    | time_value | invalid_time_value_1 | invalid_time_value_2 | valid_time_value |
    | 8:00      | 7:30                 | 6:00                 | 8:00             |

  Scenario Outline: Set validity rule for text length
    Given the user selects a cell between row 32001 and row 65536
    When the user clicks 'Data -) Validity'
    Then the 'Validity' dialog appears
    When the user clicks the 'Criteria' tab page
    And the user clicks the 'Allow' field and selects 'Text Length'
    And the user clicks 'Data' combo box and selects 'less than'
    And the user inputs '10' to 'Value' input field
    And the user clicks 'Input Help' tab page
    And the user enters the title and the text of the tip
    And the user clicks 'Show input help when cell is selected'
    And the user clicks 'Error Alert' tab page
    And the user clicks 'Action' combo box and selects 'Information'
    And the user enters the title and the error message
    And the user clicks 'Show error message when invalid values are entered'
    And the user clicks 'OK' button
    And the user clicks another cell
    And the user clicks the cell that defines validity rule again
    Then the title and the text of the help is displayed in a yellow tip box
    When the user inputs a string which length <invalid_length_value> into the cell
    Then the 'Information' message box appears
    When the user clicks the button 'OK'
    Then the input is accepted
    When the user inputs '<long_string>' in the cell
    Then the 'Information' message box appears
    When the user clicks the button 'Cancel'
    Then the input is canceled
    When the user inputs a string which length <valid_length_value> into the same cell
    Then the input is accepted
    When the user inputs a number '10' into the same cell
    Then the input is accepted

  Examples:
    | invalid_length_value | long_string        | valid_length_value |
    | 10                   | hijklmnopqrst      | 10                 |
