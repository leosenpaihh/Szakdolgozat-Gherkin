# Csoport: 71
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html

Feature: Data Validity Time Criteria

  Scenario: Define and enforce time validity rule
    Given the application is launched and a new spreadsheet document is created
    When the user selects the cells for which to define a new validity rule
    And the user clicks 'Data -) Validity'
    Then the 'Validity' dialog appears
    When the user clicks the 'Criteria' tab page
    And the user clicks the 'Allow' field and selects 'Time'
    And the user clicks the 'Data' combo box and selects 'greater than or equal to'
    And the user inputs '8:00' into the 'Value' input field
    And the user clicks the 'Input Help' tab page
    Then the 'Input Help' page is selected
    When the user enters the title 'Time'
    And the user enters the text of the tip 'greater than or equal to 8:00'
    And the user clicks 'Show input help when cell is selected'
    And the user clicks the 'Error Alert' tab page
    And the user clicks the 'Action' combo box and selects 'Warning'
    And the user enters the title and the error message
    And the user clicks 'Show error message when invalid values are entered'
    And the user clicks 'OK'
    And the user clicks another cell
    And the user clicks the cell that defines the validity rule
    Then the title and the text of help is displayed in a yellow tip box
    When the user inputs '7:30' in the cell
    Then the 'Warning' message box appears
    When the user clicks 'OK'
    Then the input is accepted
    When the user inputs '6:00' in the cell
    Then the 'Warning' message box appears
    When the user clicks 'Cancel'
    Then the input is rejected
    When the user inputs '8:00' in the cell
    Then the input is accepted

  Scenario: Define and enforce text length validity rule
    Given the application is launched and a new spreadsheet document is created
    When the user selects a cell between row 32001 and row 65536
    And the user clicks 'Data -) Validity'
    Then the 'Validity' dialog appears
    When the user clicks the 'Criteria' tab page
    Then the 'Criteria' page is selected
    When the user clicks the 'Allow' field and selects 'Text Length'
    And the user clicks the 'Data' combo box and selects 'less than'
    Then the 'Maximum' field appears
    When the user inputs '10' into the 'Value' input field
    And the user clicks the 'Input Help' tab page
    And the user enters the title and the text of the tip
    And the user clicks 'Show input help when cell is selected'
    And the user clicks the 'Error Alert' tab page
    And the user clicks the 'Action' combo box and selects 'Information'
    And the user enters the title and the error message
    And the user clicks 'Show error message when invalid values are entered'
    And the user clicks 'OK'
    Then the title and the text of the help is displayed in a yellow tip box
    When the user clicks another cell
    Then the tip disappears
    When the user clicks the cell that defines the validity rule again
    Then the title and the text of the help is displayed in a yellow tip box
    When the user inputs a string with length greater than 10 into the cell
    Then the 'Information' message box appears
    When the user clicks 'OK'
    Then the input is accepted
    When the user inputs 'hijklmnopqrst' in the cell
    Then the 'Information' message box appears
    When the user clicks 'Cancel'
    Then the input is canceled
    When the user inputs a string with length less than 10 into the same cell
    Then the input is accepted
    When the user inputs the number '10' into the same cell
    Then the input is accepted
