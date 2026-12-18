# Cluster: 71
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-395_Data_-_Validity_Time_00041.html
Feature: Data Validity - Time 00041

Scenario: Validate time constraint in spreadsheet
Given I have launched the application and created a new spreadsheet
And I select the cells for which I want to define a new validity rule
When I click Data then Validity
Then the Validity dialog appears
And I click the Criteria tab page
And I click the Allow field and select Time
And I click the Data combo box and select greater than or equal to
And I input 8:00 value to the Value input field
And I click the Input Help tab page
Then the Input Help page is selected
And I enter the title Time
And I enter the text of the tip greater than or equal to 8:00
And I click Show input help when cell is selected
And I click the Error Alert tab page
And I click the Action combo box and select Warning
And I enter the title and the error message
And I click Show error message when invalid values are entered check box
And I click the OK button
And I click another cell
And I click the cell that defines the validity rule
Then the title and the text of help is displayed in a yellow tip box
When I input 7:30 value in the cell
Then the Warning message box appears
When I click the button OK
Then the input is accepted
When I input 6:00 value in the cell
Then the Warning message box appears
When I click the button Cancel
Then the input is rejected
When I input 8:00 value in the cell
Then the input is accepted

# Source: AOOTest-391_Data_-_Validity_-_Text_Length_00103.html
Feature: Data Validity Text Length

  Background:
    Given I create a new spreadsheet document

  Scenario: Validate text length constraints in spreadsheet cells
    Given I select a cell between row 32001 and row 65536
    When I click "Data" then "Validity"
    And I click the "Criteria" tab
    And I set "Allow" to "Text Length"
    And I set "Data" to "less than"
    And I enter "10" into the "Value" field
    And I click the "Input Help" tab
    And I enter a title and text for the tip
    And I select "Show input help when cell is selected"
    And I click the "Error Alert" tab
    And I set "Action" to "Information"
    And I enter a title and error message
    And I select "Show error message when invalid values are entered"
    And I click "OK"
    Then the help tip is displayed when the cell is selected
    And the help tip disappears when I click another cell
    And the help tip is displayed when I reselect the cell
    When I input a string with length greater than 10
    Then an "Information" message box appears
    When I click "OK"
    Then the input is accepted
    When I input "hijklmnopqrst"
    Then an "Information" message box appears
    When I click "Cancel"
    Then the input is canceled
    When I input a string with length less than 10
    Then the input is accepted
    When I input "10"
    Then the input is accepted

