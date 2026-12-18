# Csoport: 37
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1933_Animation-Extrance-Random_Effect.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html

Feature: OOXML Animation and TOC Settings Support

  Scenario: Verify Random Entrance Animation Effect with OOXML MS PowerPoint support
    Given the sample document FFCMS2007FFCSD_Animation_90.pptx is opened in MS PowerPoint 2007
    When the animation effect is played by main menu or pressing F5
    Then the animation effect is observed in MS PowerPoint 2007
    And the same sample document is opened in AOO
    Then it can be opened successfully
    When the animation is played by main menu or pressing F5 in AOO Impress
    Then it displays the same between MS PowerPoint and AOO Impress

  Scenario: Verify Built-in TOC Formal Style matches MS Word 2003
    Given the sample document is opened in AOO
    When the TOC on the first page is checked
    Then the TOC in AOO is the same as that in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update
