# Csoport: 12
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-1993_Animation-Extrance-Fade_Effect.html

Feature: TOC Settings Built-In Format Classic and Animation Entrance Fade Effect

  Scenario: Verify Classic built-in TOC style matches MS Word 2003
    Given the document AOOTest-63_TOCSettings-BuiltInFormat-Classic.html is opened
    When the TOC on the first page is checked and compared with MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content

  Scenario: Update TOC preserves appearance
    Given the document AOOTest-63_TOCSettings-BuiltInFormat-Classic.html is opened
    When the TOC is updated
    Then the TOC after update is the same as before update

  Scenario: Verify Fade Effect Entrance Animation OOXML support
    Given the sample document FFCMS2007FFCSD_Animation_Fade0010.pptx is opened in MS PowerPoint 2007
    And the animation effect is observed by playing with F5
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or pressing F5, it displays the same between MS PowerPoint and AOO Impress
