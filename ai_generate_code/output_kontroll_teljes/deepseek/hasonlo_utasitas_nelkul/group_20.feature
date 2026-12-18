# Csoport: 20
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: TOC Customer File Handling
  Background:
    Given the sample files come from customers
    And Please double check it's TOC
    And Download sample file locally

  Scenario: AOOTest-88 TOC-CustomerFile
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for other attached sample files
    Then ditto

Feature: TOC Settings Comment On TOC
  Background:
    Given Add comment against TOC
    And verify the comment can be shown well when open in AOO
    And Download sample file locally

  Scenario: AOOTest-82 TOCSettings-CommentOnTOC
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

Feature: TOC Settings Empty TOC And Content
  Background:
    Given In MS Word 2003 new a document without any outline text insert an empty TOC
    And Download sample file locally

  Scenario: AOOTest-79 TOCSettings-EmptyTOCAndContent
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

Feature: TOC Settings Manually Added Modified TOC Entry
  Background:
    Given After TOC was created manually add modify and remove TOC entries
    And For these entries when open in MS Word 2003 they will be preserved until the TOC is updated
    And Download sample file locally

  Scenario: AOOTest-77 TOCSettings-ManuallyAddedModifiedTOCEntry
    When Start AOO and open sample file TOCSettings-ManuallyAddedModifiedTOCEntry-1
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for sample file TOCSettings-ManuallyAddedModifiedTOCEntry-2
    Then ditto
