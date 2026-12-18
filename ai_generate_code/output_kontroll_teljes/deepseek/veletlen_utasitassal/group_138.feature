# Csoport: 138
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html

Feature: Animation and TOC support in AOO

  Scenario: Verify Boomerang entrance animation effect in OOXML presentation
    Given a sample PowerPoint 2007 document "FFCMS2007FFCSD_Animation_Boomerang0010.pptx" is opened in MS PowerPoint 2007
    When the animation is played via main menu or F5 and the entrance effect is observed
    And the document is opened in AOO
    Then the document can be opened successfully
    And the animation displays the same between MS PowerPoint and AOO Impress

  Scenario Outline: Verify TOC comment display and format preservation between AOO and MS Word 2003
    Given a sample document is downloaded locally
    When AOO is started and the sample file is opened
    Then the sample file is opened successfully
    And the TOC on the first page is the same as that in MS Word 2003
    When the file is saved as DOC format
    Then save as is successful
    When the new saved DOC file is closed and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003
    When the new saved DOC file is reopened in MS Word 2003
    Then the TOC displays well, same as the original doc file in MS Word 2003
    When the original sample file is opened in AOO Writer
    Then the sample file is opened successfully
    When the file is saved as ODT format and reopened in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

    Examples:
      | format |
      | DOC    |
      | ODT    |
