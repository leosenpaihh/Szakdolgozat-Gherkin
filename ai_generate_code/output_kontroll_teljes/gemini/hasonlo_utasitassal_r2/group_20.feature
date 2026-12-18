# Csoport: 20
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: AOO Table of Contents Compatibility

Background:
Given the user has downloaded the sample file locally

Scenario Outline: Verify TOC compatibility across file formats and AOO/MS Word environments
Given the user starts AOO and opens <sample_file>
Then the sample file is opened successfully
And the TOC in the first page matches the TOC in MS Word 2003
When the user saves the file as DOC format
Then the file is saved successfully
And the user closes and reopens the new DOC file in AOO
And the TOC in AOO is same as in MS Word 2003
And the user opens the new DOC file in MS Word 2003
Then the TOC displays correctly as in the original file
When the user opens the original sample file in AOO writer
And the user saves the file as ODT format
And the user closes and reopens the new ODT file in AOO
Then the TOC in AOO matches the MS Word 2003 original

Examples:
| sample_file |
| CustomerFile |
| TOCSettings-CommentOnTOC |
| TOCSettings-EmptyTOCAndContent |
| TOCSettings-ManuallyAddedModifiedTOCEntry-1 |
| TOCSettings-ManuallyAddedModifiedTOCEntry-2 |
