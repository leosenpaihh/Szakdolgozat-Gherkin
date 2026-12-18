# Cluster: 97
# AI: DEEPSEEK
# Tesztesetek száma: 6

# Source: AOOTest-76_TOCSettings-MaxOutlineLevels.html
Feature: Verify TOC with max outline levels can be loaded, exported to DOC and exported to ODT

  Scenario: Verify TOC with max outline levels can be loaded, exported to DOC and exported to ODT
    Given download sample file locally
    When start AOO and open sample file
    Then sample file was opened successfully
    When check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When save it as DOC format
    Then save as successfully
    When close the new saved DOC file and repeat step 1, 2 for the new saved DOC file in AOO
    Then same result as corresponding steps
    When reopen the new saved DOC file in MS Word 2003
    Then TOC display well and same as original doc file in MS Word 2003
    When open original sample file in AOO writer
    Then sample file was opened successfully
    When save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-73_TOCSettings-TOCCrossPage.html
Feature: Verify TOC cross page can be loaded, exported to DOC and exported to ODT

  Scenario: Verify TOC cross page loading and export to DOC and ODT
    Given Download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well and same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-74_TOCSettings-TOCCrossColumn.html
Feature: Verify TOC cross column can be loaded, exported to DOC and exported to ODT

  Scenario: Verify TOC cross column can be loaded, exported to DOC and exported to ODT
    Given Download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format. Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-75_TOCSettings-OneTOCEntry.html
Feature: Verify TOC with only one entry can be loaded, exported to DOC and exported to ODT

  Scenario: Verify TOC with only one entry can be loaded, exported to DOC and exported to ODT
    Given Download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully
    When Close the the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-181_TOC-Compatibility-MS2010.html
Feature: TOC Compatibility with MS Word 2010

  Scenario: Test TOC compatibility between AOO and MS Word 2010
    Given download sample file locally
    When Start AOO and open sample file
    Then Sample file was opened successfully
    When Check the TOC in first page and compare it with that in MS Word 2010
    Then TOC in AOO is same as that in MS Word 2010
    When Save it as DOC format
    Then Save as successfully
    When Close the new saved DOC file and repeat step 1 and 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2010
    Then TOC display well same as original doc file in MS Word 2010
    When Open original sample file in AOO writer
    Then Sample file was opened successfully
    When Save it as ODT format and close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-182_TOC-Compatibility-OldOpenOffice.html
Feature: TOC Compatibility with Old OpenOffice

  Scenario: Test TOC compatibility with previous OpenOffice
    Given sample files were created via OpenOffice 1.1
    And sample files are downloaded locally
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC in the first page and compare it with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then save as is successful
    When I close the new saved DOC file and repeat steps 1 and 2 for the new saved DOC file in AOO
    Then the same result is obtained as the corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file is opened successfully
    When I save it as ODT format and close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

