# Csoport: 7
# Feltetel: veletlen_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1992_Animation-Extrance-_Expand_Effect.html

Feature: Check OOXML Support in Apache OpenOffice

  Background:
    Given the user has an apache.org account to access sample documents

  Scenario: Check OOXML support with Section Break in AOO
    Given the user opens the sample document from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break" in MS Word 2007
    When the user opens the document in AOO
    Then the document can be opened successfully
    And the section in step 1 displays the same as in step 2
    Then it displays the same between MS Word and AOO Writer

  Scenario: Check OOXML support with Expand Effect Entrance Animation Effect in AOO
    Given the user opens the sample document "FFCMS2007FFCSD_Animation_Expand0010.pptx" from "https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis" in MS PowerPoint 2007
    When the user plays the animation effect by main menu (or pressing F5)
    Then the document can be opened successfully
    And it displays the same between MS PowerPoint and AOO Impress
