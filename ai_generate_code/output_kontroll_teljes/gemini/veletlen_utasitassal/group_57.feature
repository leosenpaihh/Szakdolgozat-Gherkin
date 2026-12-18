# Csoport: 57
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-1811_Font_style.html
# Teszt: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal_00069.html

Feature: OpenOffice Test Cases

Scenario: AOOTest-73_TOCSettings-TOCCrossPage
Given AOO is started and the sample file is opened
Then the TOC in the first page should match the TOC in MS Word 2003
When the file is saved as a DOC format
And the new saved DOC file is closed and reopened in AOO
Then the TOC should match the original file
When the new saved DOC file is opened in MS Word 2003
Then the TOC should display correctly and match the original file
When the original sample file is opened in AOO writer
And the file is saved as an ODT format
And the new ODT file is closed and reopened in AOO
Then the TOC in AOO should match the TOC in MS Word 2003

Scenario: AOOTest-1811_Font_style
Given the sample document FFCMS2007FFCSW_CharacterStyle_FontStyle0000.docx is opened in MS Word 2007
When the document is opened in AOO
Then the character styles should display the same as they appear in MS Word 2007

Scenario Outline: AOOTest-388_Data_-_Validity_-_Criteria_-Whole_numbers_-less_than_or_equal
Given a new spreadsheet is created and a cell range is selected
When the user navigates to Data - Validity and selects the Criteria tab
And selects Whole Numbers from Allow
And navigates to the Error Alert tab and checks Show error message when invalid values are entered
And inputs an error message and clicks OK
When the user inputs <input_value> in the range and presses Enter
Then the system should display <expected_result>

Examples:
| input_value | expected_result |
| 99 | No message dialog |
| 100 | No message dialog |
| 101 | A stop message dialog appears |
| 45.5 | A stop message dialog appears |
| letters | A stop message dialog appears |
