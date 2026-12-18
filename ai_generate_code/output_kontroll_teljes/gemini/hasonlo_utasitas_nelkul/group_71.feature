# Csoport: 71
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html

Feature: Data Validity Rules

  Background:
    Given I launch the application
    And I create a new spreadsheet document

  Scenario: Validate time entry restrictions
    Given I select cells to define a new validity rule
    When I open the Data Validity dialog
    And I select 'Time' in the 'Allow' field
    And I set the criteria to 'greater than or equal to'
    And I input '8:00' as the value
    And I configure input help with title 'Time' and tip 'greater than or equal to 8:00'
    And I enable 'Show input help when cell is selected'
    And I set the error alert action to 'Warning'
    And I provide error title and message
    And I enable 'Show error message when invalid values are entered'
    And I confirm the changes
    And I click the cell with the validity rule
    Then a yellow tip box with the configured help text is displayed
    When I input '7:30' into the cell
    Then the Warning message box appears
    When I click 'OK'
    Then the input is accepted
    When I input '6:00' into the cell
    Then the Warning message box appears
    When I click 'Cancel'
    Then the input is rejected
    When I input '8:00' into the cell
    Then the input is accepted

  Scenario: Validate text length restrictions
    Given I select a cell between row 32001 and 65536
    When I open the Data Validity dialog
    And I select 'Text Length' in the 'Allow' field
    And I set the criteria to 'less than'
    And I input '10' in the 'Maximum' field
    And I configure input help
    And I enable 'Show input help when cell is selected'
    And I set the error alert action to 'Information'
    And I provide error title and message
    And I enable 'Show error message when invalid values are entered'
    And I confirm the changes
    And I click another cell
    Then the tip disappears
    When I click the cell with the validity rule again
    Then a yellow tip box with the configured help text is displayed
    When I input a string with length greater than 10
    Then the Information message box appears
    When I click 'OK'
    Then the input is accepted
    When I input a string with length greater than 10
    Then the Information message box appears
    When I click 'Cancel'
    Then the input is canceled
    When I input a string with length less than 10
    Then the input is accepted
    And I input a number '10' into the same cell
    Then the input is accepted
