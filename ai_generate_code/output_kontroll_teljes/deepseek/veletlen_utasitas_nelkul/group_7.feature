# Csoport: 7
# Feltetel: veletlen_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1992_Animation-Extrance-_Expand_Effect.html

Feature: OOXML MS Word Section Break Support
  Scenario: Check OOXML MS Word support with feature Section break in AOO
    Given an apache.org account is available to get the sample document
    When open the following sample documents from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break) in MS Word 2007 (see attached screenshot: *.jpg)
    And open it in AOO
    Then it can be opened successfully
    When check the section in step 1 and step 2 to see display in step 2 is the same with display in step 1
    Then it displays same between MS Word and AOO Writer

Feature: OOXML MS PowerPoint Expand Effect Entrance Animation Support
  Scenario: Check OOXML MS PowerPoint support with feature Expand Effect Entrance Animation Effect in AOO
    Given an apache.org account is available to get the sample document
    When open the sample document FFCMS2007FFCSD_Animation_Expand0010.pptx from svn (https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis) in MS PowerPoint 2007, play it by main menu (or press F5) and see animation effect (see attached: FFCMS2007FFCSD_Animation_Expand0010.avi)
    And open it in AOO
    Then it can be opened successfully
    When play it by main menu (or press F5)
    Then it displays same between MS PowerPoint and AOO Impress
