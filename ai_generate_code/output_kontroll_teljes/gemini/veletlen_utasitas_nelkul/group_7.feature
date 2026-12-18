# Csoport: 7
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1992_Animation-Extrance-_Expand_Effect.html

Feature: OOXML Compatibility Support

  Scenario: AOOTest-1782 Check OOXML(MS Word) support with feature Section break in AOO
    Given I have an apache.org account to access the sample documents
    When I open the section break sample document in MS Word 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And the section display in AOO Writer should be the same as in MS Word 2007

  Scenario: AOOTest-1992 Check OOXML(MS PowerPoint) support with feature Expand Effect Entrance Animation Effect in AOO
    Given I have an apache.org account to access the sample documents
    When I open FFCMS2007FFCSD_Animation_Expand0010.pptx in MS PowerPoint 2007
    And I play the presentation in MS PowerPoint 2007
    And I open the same document in AOO
    Then the document should open successfully in AOO
    And I play the presentation in AOO Impress
    And the animation effect should be the same between MS PowerPoint and AOO Impress
