# Csoport: 7
# Feltetel: veletlen_utasitassal
# AI: DEEPSEEK
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1992_Animation-Extrance-_Expand_Effect.html

Feature: OOXML Support in AOO

  Scenario: Check OOXML MS Word support for Section break in AOO
    Given the sample document from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break" is opened in MS Word 2007
    When the sample document is opened in AOO
    Then it can be opened successfully
    And the section display in AOO Writer is the same as in MS Word

  Scenario: Check OOXML MS PowerPoint support for Expand Effect Entrance Animation in AOO
    Given the sample document "FFCMS2007FFCSD_Animation_Expand0010.pptx" from svn "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" is opened in MS PowerPoint 2007 and played by main menu or F5
    When the sample document is opened in AOO
    Then it can be opened successfully
    And when played by main menu or F5, the animation effect displays the same in AOO Impress as in MS PowerPoint
