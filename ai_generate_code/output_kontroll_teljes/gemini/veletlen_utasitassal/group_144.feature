# Csoport: 144
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-1832_Column_with_table.html
# Teszt: AOOTest-107_PureText-Character_Color.html

Feature: Apache OpenOffice Document Compatibility and Formatting Verification

Scenario: Verify TOC cross column support in AOO
Given AOO is started and the sample file is opened
When I check the TOC in the first page and compare it with MS Word 2003
Then the TOC in AOO should match the one in MS Word 2003
And I save the file as a DOC format
And I close and reopen the saved DOC file in AOO
Then the result should match the original TOC
And I reopen the saved DOC file in MS Word 2003
Then the TOC should display correctly as in the original file
And I open the original sample file in AOO Writer
And I save it as an ODT format
And I close and reopen the saved ODT file in AOO
Then the TOC in AOO should be the same as in MS Word 2003

Scenario: Verify OOXML character border support
Given the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx is opened in MS Word 2007
When I open the document in AOO
Then the document should open successfully
And the character styles should display the same as they do in MS Word

Scenario Outline: Test character color persistence across formats
Given I have a new AOO writer document
When I insert text and set the character color
And I save the file as <format>
And I close and reopen the <format> file
Then the character color should remain the same as the original setting
And I close AOO

Examples:
| format |
| odt    |
| doc    |
