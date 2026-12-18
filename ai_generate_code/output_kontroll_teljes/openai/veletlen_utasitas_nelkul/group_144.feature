# Csoport: 144
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-74_TOCSettings-TOCCrossColumn.html
# Teszt: AOOTest-1832_Column_with_table.html
# Teszt: AOOTest-107_PureText-Character_Color.html

Feature: TOC and Character Style Verification

  Background: 
    Given the user has access to the Apache OpenOffice application

  Scenario: Verify TOC cross column can be loaded, exported to DOC and exported to ODT
    Given I download the sample file locally
    When I start AOO and open the sample file
    Then the sample file was opened successfully
    And I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then save as successfully
    When I close the newly saved DOC file
    And I repeat step 1 and 2 for the new saved DOC file in AOO
    Then the same result as corresponding steps
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as the original doc file in MS Word 2003
    When I open the original sample file in AOO Writer
    Then the sample file was opened successfully
    When I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

  Scenario: Check OOXML(MS Word) support with feature Underline style in AOO
    Given I need an apache.org account to get the sample document
    When I open the sample document FFCMS2007FFCSW_CharacterStyle_CharacterBorder0000.docx from SVN in MS Word 2007
    Then I can open it successfully
    When I open it in AOO
    Then it can be opened successfully
    When I check the character styles in step 1 and step 2
    Then the display in step 2 is the same as the display in step 1

  Scenario: Test set text character color
    Given I open AOO
    When I create a new writer document
    Then it is created successfully
    When I insert some text and set character color
    Then setting is successful
    When I save to ODT, close and reopen to check the character color
    Then it is the same as step 2
    When I save to DOC, close and reopen to check the character color
    Then it is the same as step 2
    When I close AOO
    Then it closes successfully
