# Cluster: 195
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 195

# Source: AOOTest-78_TOCSettings-ExtraContent.html
    Scenario: AOOTest-78 TOCSettings-ExtraContent
        Given Start AOO and open sample file
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-80_TOCSettings-DeleteContent.html
    Scenario: AOOTest-80 TOCSettings-DeleteContent
        Given Start AOO and open sample file
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003
