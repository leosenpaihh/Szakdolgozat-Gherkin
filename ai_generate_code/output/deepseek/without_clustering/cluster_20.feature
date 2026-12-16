# Cluster: 20
# AI: DEEPSEEK
# Tesztesetek száma: 4

# Source: AOOTest-88_TOC-CustomerFile.html
Feature: TOC display and preservation across file formats

Scenario: Verify TOC in sample file matches MS Word 2003 and persists after saving as DOC
Given the sample files come from customers, please double check it is TOC
And download sample file locally
When I start AOO and open the sample file
Then the sample file is opened successfully
When I check the TOC on the first page and compare it with that in MS Word 2003
Then the TOC in AOO is same as that in MS Word 2003
When I save it as DOC format
Then save as is successful
When I close the new saved DOC file and repeat opening and checking TOC steps for the new saved DOC file in AOO
Then the same result as corresponding steps is observed
When I reopen the new saved DOC file in MS Word 2003
Then the TOC displays well, same as original doc file in MS Word 2003

Scenario: Verify TOC persists after saving sample file as ODT
Given the sample files come from customers, please double check it is TOC
And download sample file locally
When I open original sample file in AOO writer
Then the sample file is opened successfully
When I save it as ODT format
And close and reopen the new saved ODT file in AOO
Then the TOC in AOO is same as that in MS Word 2003
When I repeat above steps for other attached sample files
Then ditto results are observed

# Source: AOOTest-82_TOCSettings-CommentOnTOC.html
Feature: TOC settings comment display in AOO

  Scenario: Add comment against TOC and verify comment display across formats
    Given a sample file is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    And the TOC in the first page is checked and compared with that in MS Word 2003
    And the TOC in AOO is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then the file is saved successfully
    When the new saved DOC file is closed and step 1 and 2 are repeated for the new saved DOC file in AOO
    Then the same result is obtained as the corresponding steps
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well and is the same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO writer
    Then the sample file is opened successfully
    When the file is saved as ODT format, closed, and the new saved ODT file is reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

# Source: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
Feature: TOC Settings - Empty TOC and Content

Scenario: Verify empty TOC in DOC and ODT formats between AOO and MS Word 2003
  Given In MS Word 2003, a new document was created without any outline text and an empty TOC was inserted
  And the sample file was downloaded locally
  When AOO is started and the sample file is opened
  Then the sample file is opened successfully
  When the TOC on the first page is checked and compared with that in MS Word 2003
  Then the TOC in AOO is the same as that in MS Word 2003
  When the file is saved as DOC format
  Then the file is saved successfully
  When the new saved DOC file is closed and steps 1 and 2 are repeated for the new saved DOC file in AOO
  Then the same result is obtained as in the corresponding steps
  When the new saved DOC file is reopened in MS Word 2003
  Then the TOC displays well and is the same as the original doc file in MS Word 2003
  When the original sample file is opened in AOO Writer
  Then the sample file is opened successfully
  When the file is saved as ODT format, closed, and the new saved ODT file is reopened in AOO
  Then the TOC in AOO is the same as that in MS Word 2003

# Source: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
Feature: TOC Settings - Manually Added Modified TOC Entry

Scenario Outline: Verify manually added, modified and removed TOC entries are preserved
  Given Start AOO and open sample file <sampleFile>
  Then Sample file was opened successfully
  When Check the TOC in first page and compare it with that in MS Word 2003
  Then TOC in AOO is same as that in MS Word 2003
  When Save it as DOC format
  Then Save as successfully
  When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
  Then Same result as corresponding steps
  When Reopen the new saved DOC file in MS Word 2003
  Then TOC display well and same as original doc file in MS Word 2003
  When Open original sample file in AOO writer
  Then Sample file was opened successfully
  When Save it as ODT format then close and reopen the new saved ODT file in AOO
  Then TOC in AOO is same as that in MS Word 2003

  Examples:
    | sampleFile |
    | TOCSettings-ManuallyAddedModifiedTOCEntry-1 |
    | TOCSettings-ManuallyAddedModifiedTOCEntry-2 |

