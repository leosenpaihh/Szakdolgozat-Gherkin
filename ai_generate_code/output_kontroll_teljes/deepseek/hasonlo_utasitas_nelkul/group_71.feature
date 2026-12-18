# Csoport: 71
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-395_Data_-_Validity_Time_00041.html
# Teszt: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html

Feature: Data Validity

  Scenario: AOOTest-395 Data - Validity Time
    Given Validation allows users to guide users through data entry in spreadsheet by restricting cells to receive specific values and ranges
    When Launch application and create a new spreadsheet document
    And Select the cells for which you want to define a new validity rule
    And Click 'Data -) Validity'
    Then The 'Validity' dialog appears
    When Click the 'Criteria' tab page
    And Click the 'Allow' field and select 'Time'
    And Click 'Data' combo box and select the item 'greater than or equal to'
    And Input '8:00' value to 'Value' input field
    And Click 'Input Help' tab page
    Then The 'Input Help' page is selected
    When Enter the title 'Time'
    And Enter the text of the tip 'greater than or equal to 8:00'
    And Click 'Show input help when cell is selected'
    And Click 'Error Alert' tab page
    And Click 'Action' combo box and select 'Warning'
    And Enter the title and the error message
    And Click 'Show error message when invalid values are entered' check box
    And Click 'OK' button
    And Click another cell
    And Click the cell that define validity rule
    Then The title and the text of help is displayed in a yellow tip box
    When Input '7:30' value in the cell
    Then The 'Warning' message box appears
    When Click the button 'OK'
    Then The input is accepted
    When Input '6:00' value in the cell
    Then The 'Warning' message box appears
    When Click the button 'Cancel'
    Then The input is rejected
    When Input '8:00' value in the cell
    Then The input is accepted
    And Manual
    And Importance:

  Scenario: AOOTest-391 Data - Validity - Text Length
    Given Create a new spreadsheet document
    When Select a cell between row 32001 and row 65536
    And Click 'Data -) Validity'
    Then The 'Validity' dialog appears
    When Click the 'Criteria' tab page
    Then The 'Criteria' page is selected
    When Click the 'Allow' field and select the item 'Text Length'
    And Click 'Data' combo box and select the item 'less than'
    Then The 'Maximum' field appears
    When Input '10' value to 'Value' input field
    And Click 'Input Help' tab page
    And Enter the title and the text of the tip
    And Click 'Show input help when cell is selected'
    And Click 'Error Alert' tab page
    And Click 'Action' combo box and select 'Information'
    And Enter the title and the error message
    And Click 'Show error message when invalid values are entered' check box
    And Click 'OK' button
    Then The title and the text of the help is displayed in a yellow tip box
    When Click another cell
    Then the tip disappear
    When Click the cell that defines validity rule again
    Then The title and the text of the help is displayed in a yellow tip box
    When Input a string which length )10 into the cell
    Then The 'Information' message box appears
    When Click the button 'OK'
    Then The input is accepted
    When Input 'hijklmnopqrst' value in the cell
    Then The 'Information' message box appears
    When Click the button 'Cancel'
    Then The input is canceled
    When Input a string which length (10 into the same cell
    Then The input is accepted
    When Input a number '10' into the same cell
    Then The input is accepted
