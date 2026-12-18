# Cluster: 97
# AI: OPENAI
# Tesztesetek száma: 6

# Source: AOOTest-76_TOCSettings-MaxOutlineLevels.html
Feature: Verify TOC with max outline levels can be loaded, exported to DOC and exported to ODT

  Background:
    Given I download the sample file locally

  Scenario: Check TOC in AOO and export functionalities
    When I start AOO and open the sample file
    Then the sample file should be opened successfully
    And I check the TOC in the first page, and compare it with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    When I save it as DOC format
    Then the save should be successful
    When I close the new saved DOC file
    And I repeat step 1 and step 2 for the new saved DOC file in AOO
    Then I should see the same results as the corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC should display well, the same as the original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file should be opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO should be the same as that in MS Word 2003

# Source: AOOTest-73_TOCSettings-TOCCrossPage.html
Feature: Verify TOC cross page can be loaded, exported to DOC and exported to ODT

  Background:
    Given Download sample file locally.

  Scenario: Export TOC to DOC and ODT formats
    When Start AOO and open sample file
    Then Sample file was opened successfully.
    When Check the TOC in first page, and compare it with that in MS Word 2003
    Then - TOC in AOO is same as that in MS Word 2003
    When Save it as DOC format
    Then Save as successfully.
    When Close the new saved DOC file, and repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    When Reopen the new saved DOC file in MS Word 2003
    Then - TOC display well, same as original doc file in MS Word 2003
    When Open original sample file in AOO writer
    Then Sample file was opened successfully.
    When Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then - TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-74_TOCSettings-TOCCrossColumn.html
Feature: Verify TOC cross column can be loaded, exported to DOC and exported to ODT

  Background:
    Given Download sample file locally

  Scenario: Verify TOC cross column functionality
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    Given Check the TOC in first page, and compare it with that in MS Word 2003
    Then TOC in AOO is same as that in MS Word 2003
    Given Save it as DOC format
    Then Save as successfully
    Given Close the new saved DOC file
    And Repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2003
    Then TOC display well, same as original doc file in MS Word 2003
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully
    Given Save it as ODT format
    And Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-75_TOCSettings-OneTOCEntry.html
Feature: Verify TOC with only one entry can be loaded, exported to DOC and exported to ODT

  Background:
    Given I have downloaded the sample file locally

  Scenario: Verify TOC functionality with single entry
    When I start AOO and open the sample file
    Then the sample file should be opened successfully

    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003

    When I save the file as DOC format
    Then it should be saved successfully

    When I close the new saved DOC file
    And I reopen the new saved DOC file in AOO
    When I check the TOC in the new saved DOC file
    Then it should show the same result as the original steps

    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC should display well, same as the original doc file in MS Word 2003

    When I open the original sample file in AOO writer
    Then the sample file should be opened successfully

    When I save the file as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO should be the same as that in MS Word 2003

# Source: AOOTest-181_TOC-Compatibility-MS2010.html
Feature: Test TOC's compatibility with MS Word 2010

  Background: 
    Given I have downloaded the sample file locally

  Scenario: Verify TOC compatibility with MS Word 2010
    Given Start AOO and open sample file
    Then Sample file was opened successfully
    Given Check the TOC in first page, and compare it with that in MS Word 2010
    Then TOC in AOO is same as that in MS Word 2010
    Given Save it as DOC format
    Then Save as successfully
    Given Close the new saved DOC file
    When I repeat step 1, 2 for the new saved DOC file in AOO
    Then Same result as corresponding steps
    Given Reopen the new saved DOC file in MS Word 2010
    Then TOC display well, same as original doc file in MS Word 2010
    Given Open original sample file in AOO writer
    Then Sample file was opened successfully
    Given Save it as ODT format
    Given Close and reopen the new saved ODT file in AOO
    Then TOC in AOO is same as that in MS Word 2003

# Source: AOOTest-182_TOC-Compatibility-OldOpenOffice.html
Feature: Test TOC's compatibility with previous OpenOffice

  Background:
    Given sample files were created via OpenOffice 1.1
    And downloaded sample files locally

  Scenario: Verify TOC compatibility with MS Word 2003
    When I start AOO and open the sample file
    Then the sample file should be opened successfully
    When I check the TOC on the first page and compare it with that in MS Word 2003
    Then the TOC in AOO should be the same as that in MS Word 2003
    When I save it as DOC format
    Then it should save successfully
    When I close the new saved DOC file
    And I repeat steps 1 and 2 for the new saved DOC file in AOO
    Then I should see the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC should display well, same as the original doc file in MS Word 2003

  Scenario: Verify TOC in ODT format
    When I open the original sample file in AOO writer
    Then the sample file should be opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO should be the same as that in MS Word 2003

