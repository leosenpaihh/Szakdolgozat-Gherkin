# Cluster: 20
# AI: GEMINI
# Tesztesetek száma: 4

Feature: Table of Contents Compatibility Testing

Background:
Given I have downloaded the sample file locally

Scenario Outline: Verify TOC compatibility and format preservation across AOO and MS Word
When I start AOO and open the "<sample_file>"
And I check the TOC in the first page and compare it with the version in MS Word 2003
And I save it as DOC format
And I close the new DOC file and verify the TOC in AOO matches MS Word 2003
And I reopen the new DOC file in MS Word 2003 and verify the TOC displays correctly
And I open the original sample file in AOO writer
And I save it as ODT format
And I close and reopen the new ODT file in AOO and verify the TOC matches MS Word 2003
Then the TOC handling should be consistent across all steps

Examples:
| sample_file |
| TOC-CustomerFile |
| TOCSettings-CommentOnTOC |
| TOCSettings-EmptyTOCAndContent |
| TOCSettings-ManuallyAddedModifiedTOCEntry-1 |
| TOCSettings-ManuallyAddedModifiedTOCEntry-2 |