# Csoport: 12
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-1993_Animation-Extrance-Fade_Effect.html

Feature: Table of Contents and Animation Compatibility

  Scenario: AOOTest-63_TOCSettings-BuiltInFormat-Classic
    Given the document has a Built-in TOC style set to Classic
    When I check the TOC in the first page
    Then the TOC should look the same as the MS Word 2003 version
    And the jump function should work by using Ctrl+Click on the TOC entry
    When I perform Update TOC
    Then the TOC should remain the same as before the update

  Scenario: AOOTest-1993_Animation-Extrance-Fade_Effect
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Fade0010.pptx
    When I open the document in MS PowerPoint 2007
    And I play the animation effect
    And I open the same document in AOO
    Then it should be opened successfully
    When I play it using the main menu or F5
    Then the animation display should be the same between MS PowerPoint and AOO Impress
