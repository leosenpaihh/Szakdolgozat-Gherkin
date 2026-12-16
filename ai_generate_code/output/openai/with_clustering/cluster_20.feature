# Cluster: 20
# AI: OPENAI
# Tesztesetek száma: 4

Feature: Verify Table of Contents (TOC) in Documents

  Background: 
    Given the user has downloaded a sample file locally

  Scenario Outline: Validate TOC in AOO and MS Word 2003
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003
    And Repeat above steps for other attached sample files
    Then ditto
    
  Examples:
    | Sample File                                       |
    | AOOTest-88_TOC-CustomerFile.html                 |
    | AOOTest-82_TOCSettings-CommentOnTOC.html         |
    | AOOTest-79_TOCSettings-EmptyTOCAndContent.html   |
    | AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html |