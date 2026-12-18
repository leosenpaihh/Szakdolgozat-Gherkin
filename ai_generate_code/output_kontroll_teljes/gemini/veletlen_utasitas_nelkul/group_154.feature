# Csoport: 154
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html

Feature: Chart creation and Data Validity criteria

Scenario: Create all type chart in Writer with default settings
Given I am in the Writer application
When I create all types of charts using default variables
Then all chart types should be successfully created

Scenario Outline: Validate Data Validity Criteria for Date not between
Given I have a new spreadsheet
And I select a cell range
When I open Data Validity and select Criteria tab
And I select 'Date' from 'Allow'
And I select 'Error Alert' tab and check 'Show error message when invalid values are entered'
And I input '<message>' in 'Error message'
And I click ok
And I input '<input_value>' in the range and press Enter
Then I verify '<expected_result>'

Examples:
| input_value | expected_result | message |
| 12/31/07 | No message dialog | Invalid Entry |
| 03/02/08 | No message dialog | Invalid Entry |
| 01/01/08 | A stop message dialog appears | Invalid Entry |
| 03/01/08 | A stop message dialog appears | Invalid Entry |
| 01/02/08 | A stop message dialog appears | Invalid Entry |
| 02/29/08 | A stop message dialog appears | Invalid Entry |
| letters | A stop message dialog appears | Invalid Entry |
| 39448 | A stop message dialog appears | Invalid Entry |
