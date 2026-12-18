# Csoport: 154
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-632_Chart_Create_AllType_Default2.html
# Teszt: AOOTest-384_Data_-_Validity_-_Criteria_-Date_-_not_between_00059.html

Feature: Chart Creation and Data Validity

Scenario: Create all type chart in Writer with default variables
Given I am working in Writer
When I create all type charts using default variables
Then the charts should be created successfully

Scenario Outline: Validate Date criteria "not between" in Calc
Given I have a new spreadsheet open
And I select a cell range
And I open the Data Validity dialog
And I select Date from Allow in the Criteria tab
And I enable Show error message in the Error Alert tab with a custom message
When I input <input_value> in the range and press Enter
Then I expect <expected_result>

Examples:
| input_value | expected_result |
| 12/31/07 | No message dialog |
| 03/02/08 | No message dialog |
| 01/01/08 | A stop message dialog appears |
| 03/01/08 | A stop message dialog appears |
| 01/02/08 | A stop message dialog appears |
| 02/29/08 | A stop message dialog appears |
| some letters | A stop message dialog appears |
| 39448 | A stop message dialog appears |
