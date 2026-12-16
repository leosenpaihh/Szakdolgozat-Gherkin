# Cluster: 164
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 164

# Source: AOOTest-72_TOCSettings.html
    Scenario: AOOTest-72 TOCSettings
        Given Start AOO and open sample file TOCSettings-1.doc
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file TOCSettings-1.doc in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        When Repeat step 1-7 for the following sample files:
        Then ditto
