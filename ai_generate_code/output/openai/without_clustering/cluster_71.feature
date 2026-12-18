# Cluster: 71
# AI: OPENAI
# Tesztesetek száma: 2

# Source: AOOTest-395_Data_-_Validity_Time_00041.html
Feature: Data Validity Time Validation

  Background:
    Given the application is launched
    And a new spreadsheet document is created

  Scenario: User guides through data entry by restricting cells to receive specific time values
    Given the cells for which you want to define a new validity rule are selected
    When the 'Data - Validity' option is clicked
    Then the 'Validity' dialog appears
    When the 'Criteria' tab page is clicked
    And the 'Allow' field is clicked and 'Time' is selected
    And the 'Data' combo box is clicked and 'greater than or equal to' is selected
    And '8:00' value is input to 'Value' input field
    When the 'Input Help' tab page is clicked
    And the title 'Time' is entered
    And the text of the tip 'greater than or equal to 8:00' is entered
    And 'Show input help when cell is selected' is clicked
    When the 'Error Alert' tab page is clicked
    And the 'Action' combo box is clicked and 'Warning' is selected
    And the title and the error message are entered
    And 'Show error message when invalid values are entered' checkbox is clicked
    When the 'OK' button is clicked
    And another cell is clicked
    And the cell that defines the validity rule is clicked
    Then the title and the text of the help are displayed in a yellow tip box
    When '7:30' value is input in the cell
    Then the 'Warning' message box appears
    When the 'OK' button is clicked
    Then the input is accepted
    When '6:00' value is input in the cell
    Then the 'Warning' message box appears
    When the 'Cancel' button is clicked
    Then the input is rejected
    When '8:00' value is input in the cell
    Then the input is accepted

# Source: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html
Feature: Spreadsheet Document Validation

  Background: 
    Given a new spreadsheet document is created

  Scenario: Test text length validity
    When I select a cell between row 32001 and row 65536
    And I click 'Data -) Validity'
    Then the 'Validity' dialog appears
    When I click the 'Criteria' tab page
    Then the 'Criteria' page is selected
    When I click the 'Allow' field and select the item 'Text Length'
    And I click 'Data' combo box and select the item 'less than'
    Then the 'Maximum' field appears
    When I input '10' value to 'Value' input field
    And I click 'Input Help' tab page
    And I enter the title and the text of the tip
    And I click 'Show input help when cell is selected'
    And I click 'Error Alert' tab page
    And I click 'Action' combo box and select 'Information'
    Then I enter the title and the error message
    And I click 'Show error message when invalid values are entered' check box
    When I click 'OK' button
    Then the title and the text of the help is displayed in a yellow tip box
    When I click another cell
    Then the tip disappears
    When I click the cell that defines validity rule again
    Then the title and the text of the help is displayed in a yellow tip box
    When I input a string which length )10 into the cell
    Then the 'Information' message box appears
    When I click the button 'OK'
    Then the input is accepted
    When I input 'hijklmnopqrst' value in the cell
    Then the 'Information' message box appears
    When I click the button 'Cancel'
    Then the input is canceled
    When I input a string which length (10 into the same cell
    Then the input is accepted
    When I input a number '10' into the same cell
    Then the input is accepted

