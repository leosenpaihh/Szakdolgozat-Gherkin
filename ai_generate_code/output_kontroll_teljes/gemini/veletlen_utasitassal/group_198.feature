# Csoport: 198
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1817_Animation-Emphasis-Basic-Style_Empahsis_Effect.html
# Teszt: AOOTest-1958_Animation-Extrance-Shape_In_Direction_Circle_Shape_Effect.html

Feature: OOXML PowerPoint Animation Support

  Background:
    Given I have access to the Apache OpenOffice test data repository

  Scenario Outline: Verify OOXML animation effects in AOO Impress
    Given I have the sample document <document_name> from the repository
    When I open the document in MS PowerPoint 2007
    And I play the animation in MS PowerPoint 2007
    And I open the document in AOO Impress
    Then the document should open successfully
    And the animation should display the same in AOO Impress as in MS PowerPoint 2007

    Examples:
      | document_name                            |
      | FFCMS2007FFCSD_Animation_70.pptx         |
      | FFCMS2007FFCSD_Animation_Circle0010.pptx |
