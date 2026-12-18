# Cluster: 61
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Connect to existing database files

Scenario Outline: Connect to an existing database file via Database Wizard
Given I launch AOO and click Database
When I select "Connect to an existing database file" in the Database Wizard
And I select "<db_type>" in the dropdown listbox
And I click Next
And I click Browse and select the folder containing <file_type> files and click OK
And I check the option "<file_type>" and click Finish
And I save the file as an odb file
Then the Tasks zone shows "Create Table in Design View" and "Use Wizard to Create Table" as disabled
And the Description area is empty
And the Tables zone lists all tables from the files
And the Preview zone shows a snapshot for each table
And the Status bar shows Database type as "<db_type>" with correct path

Examples:
| db_type | file_type |
| Text | 'Comma separated value' files (*.csv) |
| Spreasheet | SpreadSheet files |

Scenario: Verify Spreadsheet alignment in AOO Calc
Given JRE is properly installed
When I open the sample document "MS2007FFCSC_CellStyle_Alignment.xlsx" in MS Excel 2007
And I open the same document in AOO
Then the alignment attributes in AOO Calc display the same as in MS Excel 2007