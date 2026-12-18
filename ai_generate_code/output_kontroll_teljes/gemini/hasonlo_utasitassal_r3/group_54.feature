# Csoport: 54
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-11_Remove_a_sheet_from_SpreadSheet_document.html
# Teszt: AOOTest-10_Rename_Sheet_name.html

Feature: Spreadsheet sheet management

Background:
Given a new Spreadsheet document is created

Scenario Outline: Manage spreadsheet sheets
When I rename the sheet to "<new_name>"
And I save the document
And I reopen the document
Then the sheet name should be "<new_name>"

Examples:
| new_name |
| Sheet2   |

Scenario: Remove a sheet from Spreadsheet document
Given I have renamed the sheet to "Sheet2"
And I save the document
When I delete the sheet
Then the sheet should be removed successfully
And I save the document
And I reopen the document
Then the sheet should no longer exist
