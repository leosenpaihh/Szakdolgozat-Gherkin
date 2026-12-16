# Cluster: 20
# AI: GEMINI
# Tesztesetek száma: 4

# Source: AOOTest-88_TOC-CustomerFile.html
Feature: Customer file TOC verification

Scenario: Verify TOC consistency between AOO and MS Word 2003
  Given AOO is started
  And the original sample file is opened in AOO writer
  When I compare the TOC in the first page with the TOC in MS Word 2003
  Then the TOC in AOO is same as that in MS Word 2003
  And I save the file as DOC format successfully
  And I close the new saved DOC file
  And I open the new saved DOC file in AOO
  And the TOC in the new saved DOC file is the same as the original
  And I open the new saved DOC file in MS Word 2003
  Then the TOC is displayed correctly and matches the original doc file in MS Word 2003
  And I open the original sample file in AOO writer
  And I save it as ODT format
  And I close and reopen the new saved ODT file in AOO
  Then the TOC in AOO is same as that in MS Word 2003
  And I repeat the above steps for other attached sample files

# Source: AOOTest-82_TOCSettings-CommentOnTOC.html
Feature: Add comment against TOC and verify compatibility

  Scenario: Add comment against TOC and verify TOC integrity across formats
    Given I download the sample file locally
    And I start AOO and open the sample file
    Then the sample file is opened successfully
    And the TOC in the first page matches the one in MS Word 2003
    When I save the file as DOC format
    Then the file is saved successfully
    And I close the new DOC file
    And I open the new DOC file in AOO
    Then the TOC in AOO matches the MS Word 2003 version
    When I open the new DOC file in MS Word 2003
    Then the TOC displays correctly as in the original file
    And I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save the file as ODT format
    And I close and reopen the new ODT file in AOO
    Then the TOC in AOO matches the MS Word 2003 version

# Source: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
Feature: TOC Settings Empty TOC and Content

Scenario: Verify empty TOC and content behavior between AOO and MS Word 2003
Given a new MS Word 2003 document with no outline text and an empty TOC
And the sample file is downloaded locally
When I start AOO and open the sample file
Then the sample file is opened successfully
And the TOC in the first page matches the TOC in MS Word 2003
When I save the file as DOC format
Then the file is saved successfully
When I close the saved DOC file and repeat the verification steps in AOO
Then the results match the initial verification
When I reopen the saved DOC file in MS Word 2003
Then the TOC displays correctly as in the original file
When I open the original sample file in AOO Writer
Then the sample file is opened successfully
When I save the file as ODT format
And I close and reopen the saved ODT file in AOO
Then the TOC in AOO matches the TOC in MS Word 2003

# Source: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
Feature: TOC Settings Manually Added Modified TOC Entry

Scenario Outline: Manage manually added, modified, and removed TOC entries
Given I start AOO and open sample file <filename>
Then the sample file is opened successfully
And the TOC in AOO matches the TOC in MS Word 2003
When I save the file as DOC format
Then it saves successfully
When I close the saved DOC file and reopen it in AOO
Then the TOC matches the MS Word 2003 version
When I reopen the saved DOC file in MS Word 2003
Then the TOC displays correctly as the original file
When I open the original sample file in AOO writer
Then the sample file is opened successfully
When I save the file as ODT format
And I close and reopen the saved ODT file in AOO
Then the TOC in AOO matches the MS Word 2003 version

Examples:
| filename |
| TOCSettings-ManuallyAddedModifiedTOCEntry-1 |
| TOCSettings-ManuallyAddedModifiedTOCEntry-2 |

