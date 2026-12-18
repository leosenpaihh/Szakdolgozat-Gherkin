# Cluster: 97
# AI: GEMINI
# Tesztesetek száma: 6

Feature: TOC Compatibility and Settings Verification

Background:
Given the sample file has been downloaded locally

Scenario Outline: Verify TOC settings and compatibility for document types
When I start AOO and open the sample file
Then the sample file should be opened successfully
And the TOC in the first page should be the same as that in <comparison_application>
When I save the file as a DOC format
Then the save should be successful
And closing and reopening the DOC file in AOO should yield the same TOC result
And reopening the saved DOC file in <comparison_application> should display the TOC correctly
When I open the original sample file in AOO writer
Then the sample file should be opened successfully
When I save it as ODT format
And I close and reopen the new saved ODT file in AOO
Then the TOC in AOO should be the same as that in <comparison_application>

Examples:
| test_case | comparison_application |
| AOOTest-76_TOCSettings-MaxOutlineLevels.html | MS Word 2003 |
| AOOTest-73_TOCSettings-TOCCrossPage.html | MS Word 2003 |
| AOOTest-74_TOCSettings-TOCCrossColumn.html | MS Word 2003 |
| AOOTest-75_TOCSettings-OneTOCEntry.html | MS Word 2003 |
| AOOTest-181_TOC-Compatibility-MS2010.html | MS Word 2010 |
| AOOTest-182_TOC-Compatibility-OldOpenOffice.html | MS Word 2003 |