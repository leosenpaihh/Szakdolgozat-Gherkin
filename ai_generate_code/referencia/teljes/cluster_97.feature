# Cluster: 97
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 6

Feature: Cluster 97

# Source: AOOTest-76_TOCSettings-MaxOutlineLevels.html
    Scenario: AOOTest-76 TOCSettings-MaxOutlineLevels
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

# Source: AOOTest-73_TOCSettings-TOCCrossPage.html
    Scenario: AOOTest-73 TOCSettings-TOCCrossPage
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

# Source: AOOTest-74_TOCSettings-TOCCrossColumn.html
    Scenario: AOOTest-74 TOCSettings-TOCCrossColumn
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

# Source: AOOTest-75_TOCSettings-OneTOCEntry.html
    Scenario: AOOTest-75 TOCSettings-OneTOCEntry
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

# Source: AOOTest-181_TOC-Compatibility-MS2010.html
    Scenario: AOOTest-181 TOC-Compatibility-MS2010
        Given Start AOO and open sample file
        Then Sample file was opened successfully.
        When Check the TOC in first page, and compare it with that in MS Word 2010.
        Then - TOC in AOO is same as that in MS Word 2010
        When Save it as DOC format
        Then Save as successfully.
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        Then Same result as corresponding steps
        When Reopen the new saved DOC file in MS Word 2010.
        Then - TOC display well, same as original doc file in MS Word 2010
        When Open original sample file in AOO writer,
        Then Sample file was opened successfully.
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-182_TOC-Compatibility-OldOpenOffice.html
    Scenario: AOOTest-182 TOC-Compatibility-OldOpenOffice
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
