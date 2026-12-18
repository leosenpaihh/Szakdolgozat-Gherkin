# Cluster: 164
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 164

# Source: AOOTest-72_TOCSettings.html
    Scenario: AOOTest-72 TOCSettings
        Given Start AOO and open sample file TOCSettings-1.doc
        Then Sample file was opened successfully.
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        Then - TOC in AOO is same as that in MS Word 2003
        When Save it as DOC format
        Then Save as successfully.
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        Then Same result as corresponding steps
        When Reopen the new saved DOC file in MS Word 2003.
        Then - TOC display well, same as original doc file in MS Word 2003
        When Open original sample file TOCSettings-1.doc in AOO writer,
        Then Sample file was opened successfully.
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003
        When Repeat step 1-7 for the following sample files:
        Then ditto
