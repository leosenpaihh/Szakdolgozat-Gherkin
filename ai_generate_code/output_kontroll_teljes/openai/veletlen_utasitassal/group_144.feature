# Csoport: 144
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-1832_Column_with_table.html
# Teszt: AOOTest-107_PureText-Character_Color.html

Feature: Verify document handling and formatting in AOO

  Background:
    Given I have an Apache OpenOffice account
    And I have access to the necessary sample documents

  Scenario Outline: Verify TOC cross column can be loaded, exported to DOC and exported to ODT
    When I start AOO and open the sample file "<sample_file>"
    Then the sample file is opened successfully
    And I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then save is successful
    When I close the new saved DOC file
    When I repeat the steps to check TOC for the new saved DOC file in AOO
    Then I get the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as original doc file in MS Word 2003
    When I open the original sample file in AOO writer
    Then the sample file is opened successfully
    When I save it as ODT format
    When I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Examples:
    | sample_file                                      |
    | AOOTest-74_TOCSettings-TOCCrossColumn.html     |

  Scenario Outline: Check OOXML (MS Word) support with Underline style in AOO
    When I open the sample document "<sample_document>" in MS Word 2007
    Then I should see the attached screenshot 
    When I open it in AOO
    Then it is opened successfully
    Then I check the character styles in both versions
    Then it displays the same between MS Word and AOO Writer

  Examples:
    | sample_document                                      |
    | FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx |

  Scenario: Test set text character color and save to various formats
    When I open AOO
    Then I create a new writer document
    And I insert some text and set the character color
    Then the setting is successful
    When I save to ODT format
    When I close and reopen the ODT file to check the character color
    Then it matches the previously set color
    When I save to DOC format
    When I close and reopen the DOC file to check the character color
    Then it matches the previously set color
    When I close AOO
    Then I close successfully
