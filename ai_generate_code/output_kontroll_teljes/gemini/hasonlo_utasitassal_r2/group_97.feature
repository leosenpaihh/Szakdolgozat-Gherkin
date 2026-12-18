# Csoport: 97
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-76_TOCSettings-MaxOutlineLevels.html
# Teszt: AOOTest-73_TOCSettings-TOCCrossPage.html
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-75_TOCSettings-OneTOCEntry.html
# Teszt: AOOTest-181_TOC-Compatibility-MS2010.html
# Teszt: AOOTest-182_TOC-Compatibility-OldOpenOffice.html

Feature: Verify TOC settings and compatibility

Background:
Given the sample file is downloaded locally

Scenario Outline: Verify TOC functionality across different document settings and compatibility
Given I start AOO and open the <sample_file>
Then the sample file should open successfully
And the TOC in AOO should match that in <target_application>
When I save the file as DOC format
And I close and reopen the new saved DOC file in AOO
Then the TOC should match the original results
And I reopen the new saved DOC file in <target_application>
Then the TOC should display correctly as in the original file
When I open the original sample file in AOO writer
And I save it as ODT format
And I close and reopen the new saved ODT file in AOO
Then the TOC in AOO should match that in <target_application>

Examples:
| sample_file | target_application |
| AOOTest-76_TOCSettings-MaxOutlineLevels | MS Word 2003 |
| AOOTest-73_TOCSettings-TOCCrossPage | MS Word 2003 |
| AOOTest-74_TOCSettings-TOCCrossColumn | MS Word 2003 |
| AOOTest-75_TOCSettings-OneTOCEntry | MS Word 2003 |
| AOOTest-181_TOC-Compatibility-MS2010 | MS Word 2010 |
| AOOTest-182_TOC-Compatibility-OldOpenOffice | MS Word 2003 |
