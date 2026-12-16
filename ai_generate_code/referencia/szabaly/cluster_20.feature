# Cluster: 20
# Referencia: szabalyalapu
# Tesztesetek száma: 4

Feature: Cluster 20

# Source: AOOTest-88_TOC-CustomerFile.html
    Scenario: AOOTest-88 TOC-CustomerFile
        Given Start AOO and open sample file
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        When Repeat above steps for other attached sample files
        Then ditto

# Source: AOOTest-82_TOCSettings-CommentOnTOC.html
    Scenario: AOOTest-82 TOCSettings-CommentOnTOC
        Given Start AOO and open sample file
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-79_TOCSettings-EmptyTOCAndContent.html
    Scenario: AOOTest-79 TOCSettings-EmptyTOCAndContent
        Given Start AOO and open sample file
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-77_TOCSettings-ManuallyAddedModifiedTOCEntry.html
    Scenario: AOOTest-77 TOCSettings-ManuallyAddedModifiedTOCEntry
        Given Start AOO and open sample file TOCSettings-ManuallyAddedModifiedTOCEntry-1
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        When Repeat above steps for sample file TOCSettings-ManuallyAddedModifiedTOCEntry-2
        Then ditto
