# Csoport: 7
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1992_Animation-Extrance-_Expand_Effect.html

Feature: Check OOXML Support in AOO

  Background:
    Given I have an apache.org account to access sample documents

  Scenario Outline: Verify section break support in AOO
    When I open the sample document "<document_url>" in MS Word 2007
    Then it should be opened successfully in AOO
    And the section display in AOO should be the same as in MS Word

    Examples:
      | document_url                                                                                  |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break |

  Scenario Outline: Verify Expand Effect Entrance Animation in AOO
    When I open the sample document "<document_url>" in MS PowerPoint 2007
    And I play it by main menu (or press F5)
    Then it should be opened successfully in AOO
    And the animation effect should be the same between MS PowerPoint and AOO Impress

    Examples:
      | document_url                                                                                           |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis/FFCMS2007FFCSD_Animation_Expand0010.pptx |
