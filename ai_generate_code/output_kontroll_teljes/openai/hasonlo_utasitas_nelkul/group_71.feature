# Csoport: 71
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html

Feature: Data Validity in Spreadsheet

  Background: 
    Given I launch the application and create a new spreadsheet document

  Scenario: Validity Rule for Time
    Given I select the cells for which I want to define a new validity rule
    When I click 'Data -) Validity'
    Then the 'Validity' dialog appears
    When I click the 'Criteria' tab page
    When I click the 'Allow' field and select 'Time'
    When I click 'Data' combo box and select the item 'greater than or equal to'
    And I input '8:00' value to 'Value' input field
    When I click 'Input Help' tab page
    And I enter the title 'Time'
    And I enter the text of the tip 'greater than or equal to 8:00'
    And I click 'Show input help when cell is selected'
    When I click 'Error Alert' tab page
    When I click 'Action' combo box and select 'Warning'
    And I enter the title and the error message
    And I click 'Show error message when invalid values are entered'
    When I click 'OK' button
    And I click another cell
    And I click the cell that define validity rule
    Then the title and the text of help is displayed in a yellow tip box
    When I input '7:30' value in the cell
    Then the 'Warning' message box appears
    When I click the button 'OK'
    Then the input is accepted
    When I input '6:00' value in the cell
    Then the 'Warning' message box appears
    When I click the button 'Cancel'
    Then the input is rejected
    When I input '8:00' value in the cell
    Then the input is accepted

  Scenario: Validity Rule for Text Length
    Given I select a cell between row 32001 and row 65536
    When I click 'Data -) Validity'
    Then the 'Validity' dialog appears
    When I click the 'Criteria' tab page
    When I click the 'Allow' field and select the item 'Text Length'
    When I click 'Data' combo box and select the item 'less than'
    Then the 'Maximum' field appears
    When I input '10' value to 'Value' input field
    When I click 'Input Help' tab page
    And I enter the title and the text of the tip
    And I click 'Show input help when cell is selected'
    When I click 'Error Alert' tab page
    When I click 'Action' combo box and select 'Information'
    And I enter the title and the error message
    And I click 'Show error message when invalid values are entered'
    When I click 'OK' button
    Then the title and the text of the help is displayed in a yellow tip box
    When I click another cell
    Then the tip disappear
    When I click the cell that defines validity rule again
    Then the title and the text of the help is displayed in a yellow tip box
    When I input a string which length < 10 into the cell
    Then the 'Information' message box appears
    When I click the button 'OK'
    Then the input is accepted
    When I input 'hijklmnopqrst' value in the cell
    Then the 'Information' message box appears
    When I click the button 'Cancel'
    Then the input is canceled
    When I input a string which length <= 10 into the same cell
    Then the input is accepted
    When I input a number '10' into the same cell
    Then the input is accepted
