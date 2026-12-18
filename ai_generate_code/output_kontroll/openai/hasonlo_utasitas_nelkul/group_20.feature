# Csoport: 20
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-88_TOC-CustomerFile.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html
# Teszt: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
# Teszt: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html

Feature: Verify Table of Contents (TOC) functionality in AOO

  Background:
    Given Download sample file locally.

  Scenario: Verify TOC in customer file
    Given Start AOO and open sample file "AOOTest-88_TOC-CustomerFile.html"
    Then Sample file was opened successfully.
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully.
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for other attached sample files
    Then ditto

  Scenario: Verify comment on TOC
    Given Start AOO and open sample file "AOOTest-82_TOCSettings-CommentOnTOC.html"
    Then Sample file was opened successfully.
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully.
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Verify empty TOC and content
    Given Start AOO and open sample file "AOOTest-79_TOCSettings-EmptyTOCAndContent.html"
    Then Sample file was opened successfully.
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully.
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

  Scenario: Verify manually added modified TOC entry
    Given Start AOO and open sample file "AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html"
    Then Sample file was opened successfully.
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully.
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully.
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003
    When Repeat above steps for sample file "AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry-2"
    Then ditto
