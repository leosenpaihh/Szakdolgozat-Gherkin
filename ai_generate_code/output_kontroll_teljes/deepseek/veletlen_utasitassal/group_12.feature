# Csoport: 12
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-1993_Animation-Extrance-Fade_Effect.html

Feature: TOC Settings Built-in Format Classic

  Scenario: Verify Classic built-in TOC style matches MS Word 2003
    Given the document AOOTest-63_TOCSettings-BuiltInFormat-Classic.html is open
    When I check the TOC in the first page
    Then the TOC in AOO is the same as that in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content

  Scenario: Update TOC preserves appearance
    Given the document AOOTest-63_TOCSettings-BuiltInFormat-Classic.html is open
    When I update the TOC
    Then the TOC after update is the same as before update

Feature: Animation Entrance Fade Effect

  Background:
    Given an apache.org account is available to get the sample document

  Scenario: Open and play Fade entrance animation in MS PowerPoint 2007
    Given the sample document FFCMS2007FFCSD_Animation_Fade0010.pptx from svn is opened in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then the animation effect is displayed as in FFCMS2007FFCSD_Animation_Fade0010.avi

  Scenario: Open sample document in AOO
    Given the sample document FFCMS2007FFCSD_Animation_Fade0010.pptx is opened in AOO
    Then it can be opened successfully

  Scenario: Play Fade entrance animation in AOO Impress
    Given the sample document FFCMS2007FFCSD_Animation_Fade0010.pptx is opened in AOO
    When I play it by main menu or press F5
    Then it displays the same between MS PowerPoint and AOO Impress
