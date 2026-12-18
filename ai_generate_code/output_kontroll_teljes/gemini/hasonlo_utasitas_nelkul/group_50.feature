# Csoport: 50
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-283_Extend_Text__Cell_Properties_Numbers_Format_code_Color.html
# Teszt: AOOTest-284_Extend_Text__Cell_Properties_Numbers_Format_code_Decimal_places.html
# Teszt: AOOTest-285_Extend_Text__Cell_Properties_Numbers_Format_code_Use_native_characters_.html

Feature: Extend text cell properties for number format codes

Background:
Given a new spreadsheet is created

Scenario Outline: Verify application and modification of number format codes
When I enter a decimal into a cell and select it
And I enter the 'Format Cells' dialog and activate the Numbers tab
Then the category should be General by default and the Format code field should be disabled
When I change the category
Then the category is changed and the default format is selected
When I enter "<format_code>" into the Format code field
Then the customized format code is entered and the preview updates properly
When I ensure the format code is not duplicated and click Add
Then the new format is added to the list
When I click OK
Then the new format should be properly applied
When I perform undo and redo actions
Then the undo and redo should perform properly without removing customized formats
And I save and close the file and reopen it to verify the file is saved properly

Examples:
| format_code |
| #.00;(RED)-#.00;(BLUE)0.00 |
| ####.#;-000.0 |
| (NatNum1)($-411)0.00 |
