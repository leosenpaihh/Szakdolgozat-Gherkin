# Cluster: 195
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 195

# Source: AOOTest-78_TOCSettings-ExtraContent.html
    Scenario: AOOTest-78 TOCSettings-ExtraContent
        Given Start AOO and open sample file
        Then Sample file was opened successfully.
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        Then - TOC in AOO is same as that in MS Word 2003
        When Save it as DOC format
        Then Save as successfully.
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        Then Same result as corresponding steps
        When Reopen the new saved DOC file in MS Word 2003.
        Then - TOC display well, same as original doc file in MS Word 2003
        When Open original sample file in AOO writer,
        Then Sample file was opened successfully.
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-80_TOCSettings-DeleteContent.html
    Scenario: AOOTest-80 TOCSettings-DeleteContent
        Given Start AOO and open sample file
        Then Sample file was opened successfully.
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        Then - TOC in AOO is same as that in MS Word 2003
        When Save it as DOC format
        Then Save as successfully.
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        Then Same result as corresponding steps
        When Reopen the new saved DOC file in MS Word 2003.
        Then - TOC display well, same as original doc file in MS Word 2003
        When Open original sample file in AOO writer,
        Then Sample file was opened successfully.
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003
