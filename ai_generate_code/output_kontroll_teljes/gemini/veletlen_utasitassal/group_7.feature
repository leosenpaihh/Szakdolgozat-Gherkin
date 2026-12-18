# Csoport: 7
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1992_Animation-Extrance-_Expand_Effect.html

Feature: OOXML Support in AOO

  Scenario Outline: Verify OOXML feature compatibility between MS Office and AOO
    Given I have access to the sample document at <url>
    When I open the document in MS Office
    And I play or verify the document feature
    And I open the document in AOO
    Then the document should open successfully
    And the feature display in AOO should match the display in MS Office

    Examples:
      | url                                                                                                        |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_Word_2007/break/section_break           |
      | https://svn.apache.org/repos/asf/openoffice/test/test-data/ooxml/MS_PowerPoint_2007/animation/emphasis      |
