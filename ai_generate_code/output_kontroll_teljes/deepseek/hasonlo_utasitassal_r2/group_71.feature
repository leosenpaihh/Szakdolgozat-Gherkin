# Csoport: 71
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html

Feature: Data Validity

  Background:
    Given launch application and create a new spreadsheet document

  Scenario: Validity rule for time entries with warning alert
    Given select the cells for which you want to define a new validity rule
    When click 'Data -> Validity'
    Then the 'Validity' dialog appears
    When click the 'Criteria' tab page
    And click the 'Allow' field and select 'Time'
    And click 'Data' combo box and select the item 'greater than or equal to'
    And input '8:00' value to 'Value' input field
    And click 'Input Help' tab page
    Then the 'Input Help' page is selected
    When enter the title 'Time'
    And enter the text of the tip 'greater than or equal to 8:00'
    And click 'Show input help when cell is selected'
    And click 'Error Alert' tab page
    And click 'Action' combo box and select 'Warning'
    And enter the title and the error message
    And click 'Show error message when invalid values are entered' check box
    And click 'OK' button
    And click another cell
    And click the cell that defines validity rule
    Then the title and the text of help is displayed in a yellow tip box
    When input '7:30' value in the cell
    Then the 'Warning' message box appears
    When click the button 'OK'
    Then the input is accepted
    When input '6:00' value in the cell
    Then the 'Warning' message box appears
    When click the button 'Cancel'
    Then the input is rejected
    When input '8:00' value in the cell
    Then the input is accepted

  Scenario: Validity rule for text length with information alert
    Given select a cell between row 32001 and row 65536
    When click 'Data -> Validity'
    Then the 'Validity' dialog appears
    When click the 'Criteria' tab page
    Then the 'Criteria' page is selected
    When click the 'Allow' field and select the item 'Text Length'
    And click 'Data' combo box and select the item 'less than'
    Then the 'Maximum' field appears
    When input '10' value to 'Value' input field
    And click 'Input Help' tab page
    And enter the title and the text of the tip
    And click 'Show input help when cell is selected'
    And click 'Error Alert' tab page
    And click 'Action' combo box and select 'Information'
    And enter the title and the error message
    And click 'Show error message when invalid values are entered' check box
    And click 'OK' button
    Then the title and the text of the help is displayed in a yellow tip box
    When click another cell
    Then the tip disappears
    When click the cell that defines validity rule again
    Then the title and the text of the help is displayed in a yellow tip box
    When input a string which length > 10 into the cell
    Then the 'Information' message box appears
    When click the button 'OK'
    Then the input is accepted
    When input 'hijklmnopqrst' value in the cell
    Then the 'Information' message box appears
    When click the button 'Cancel'
    Then the input is canceled
    When input a string which length < 10 into the same cell
    Then the input is accepted
    When input a number '10' into the same cell
    Then the input is accepted
