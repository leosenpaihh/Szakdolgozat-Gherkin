# Csoport: 138
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html

Feature: OOXML PowerPoint Boomerang Animation Support

  Scenario: Check OOXML MS PowerPoint support with Boomerang Entrance Animation Effect
    Given I have an apache.org account to access the sample document
    When I open the sample document FFCMS2007FFCSD_Animation_Boomerang0010.pptx in AOO
    Then it can be opened successfully
    And playing the presentation displays the same animation effect between MS PowerPoint and AOO Impress

Feature: TOC Settings and Comment Functionality

  Scenario: Add comment against TOC and verify compatibility
    Given I have downloaded the sample file locally
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    And the TOC in the first page matches the TOC in MS Word 2003
    When I save the file as DOC format
    Then it saves successfully
    When I close and reopen the new saved DOC file in AOO
    Then the TOC remains the same as in MS Word 2003
    When I open the new saved DOC file in MS Word 2003
    Then the TOC displays well and matches the original document
    When I open the original sample file in AOO writer
    And I save it as ODT format
    And I close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is same as that in MS Word 2003
