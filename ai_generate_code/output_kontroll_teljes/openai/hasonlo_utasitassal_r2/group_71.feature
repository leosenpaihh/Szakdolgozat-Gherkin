# Csoport: 71
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html

Feature: Data Validity Rules in Spreadsheet

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario Outline: Setting validity rules for cell inputs
    Given the user selects the cells for which to define a validity rule
    When the user clicks 'Data -) Validity'
    Then the 'Validity' dialog appears
    When the user clicks the 'Criteria' tab page
    And the user clicks the 'Allow' field and selects <criteria>
    And the user clicks 'Data' combo box and selects <condition>
    And the user inputs <value> into the 'Value' input field
    And the user clicks 'Input Help' tab page
    And the user enters the title <title> 
    And the user enters the text <tip>
    And the user clicks 'Show input help when cell is selected'
    And the user clicks 'Error Alert' tab page
    And the user clicks 'Action' combo box and selects <action>
    And the user enters the title and the error message
    And the user clicks 'Show error message when invalid values are entered' check box
    And the user clicks 'OK' button
    And the user clicks another cell
    And the user clicks the cell that defines the validity rule
    Then the title and the text of the help is displayed in a yellow tip box
    When the user inputs <test_value> into the cell
    Then <result> appears
    And the input is <acceptance>

  Examples:
    | criteria        | condition                       | value | title  | tip                          | action      | test_value              | result                          | acceptance  |
    | Time            | greater than or equal to       | 8:00  | Time   | greater than or equal to 8:00 | Warning     | 7:30                   | The 'Warning' message box appears | rejected     |
    | Time            | greater than or equal to       | 8:00  | Time   | greater than or equal to 8:00 | Warning     | 6:00                   | The 'Warning' message box appears | rejected     |
    | Time            | greater than or equal to       | 8:00  | Time   | greater than or equal to 8:00 | Warning     | 8:00                   | input accepted                   | accepted     |
    | Text Length     | less than                      | 10    | Title  | Input length tip             | Information | A string with length 10 | The 'Information' message box appears | accepted     |
    | Text Length     | less than                      | 10    | Title  | Input length tip             | Information | hijklmnopqrst           | The 'Information' message box appears | canceled     |
    | Text Length     | less than                      | 10    | Title  | Input length tip             | Information | A string with length 10 | input accepted                   | accepted     |
    | Text Length     | less than                      | 10    | Title  | Input length tip             | Information | 10                      | input accepted                   | accepted     |
