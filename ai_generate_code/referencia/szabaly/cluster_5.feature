# Cluster: 5
# Referencia: szabalyalapu
# Tesztesetek száma: 4

Feature: Cluster 5

# Source: AOOTest-83_TOC-MarkText-TCField.html
    Scenario: AOOTest-83 TOC-MarkText-TCField
        Given Start AOO and open sample file
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-81_TOCSettings-CustomTOCStyle.html
    Scenario: AOOTest-81 TOCSettings-CustomTOCStyle
        Given Start AOO and open sample file
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        When Repeat above steps for all sample files
        Then ditto

# Source: AOOTest-84_TOC-MarkText-OutlineLevelFormatting.html
    Scenario: AOOTest-84 TOC-MarkText-OutlineLevelFormatting
        Given Start AOO and open sample file
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        Then - TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-85_TOC-MarkText-HeadingStyles.html
    Scenario: AOOTest-85 TOC-MarkText-HeadingStyles
        Given Start AOO and open sample file
        When Check the TOC in first page, and compare it with that in MS Word 2003.
        When Save it as DOC format
        When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO.
        When Reopen the new saved DOC file in MS Word 2003.
        When Open original sample file in AOO writer,
        When Save it as ODT format. Close and reopen the new saved ODT file in AOO.
        When Repeat above steps for othe attached sample files.
        Then ditto
