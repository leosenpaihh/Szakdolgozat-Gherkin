# Csoport: 44
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-331_Meta_character_for_Spreadsheet_regular_expression_LOOKUP.html
# Teszt: AOOTest-330_Meta_character_for_Spreadsheet_regular_expression_HLOOKUP.html
# Teszt: AOOTest-333_AOO4.0Meta_character_for_Spreadsheet_regular_expression_MATCH.html

Feature: Spreadsheet regular expression support for meta characters

Background:
Given the AOO application is launched
And the sample ods file is opened

Scenario Outline: Verify meta characters work correctly in spreadsheet formulas
When I check the results for formula "<formula>"
Then the meta characters should work correctly as expected
But saving the file as an Excel file should not be supported

Examples:
| formula |
| LOOKUP  |
| HLOOKUP |
| MATCH   |
