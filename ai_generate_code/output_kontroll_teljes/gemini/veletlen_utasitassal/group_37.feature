# Csoport: 37
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1933_Animation-Extrance-Random_Effect.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html

Feature: OpenOffice Document Compatibility Verification

  Scenario: Verify Random Entrance Animation Effect in OOXML documents
    Given I have access to the Apache OpenOffice test repository
    And I have downloaded the sample document "FFCMS2007FFCSD_Animation_90.pptx"
    When I open the document in Apache OpenOffice Impress
    Then the document should open successfully
    And playing the animation should result in the same visual effect as seen in MS PowerPoint 2007

  Scenario Outline: Verify Built-in Table of Contents formal style compatibility
    Given I have downloaded the sample TOC document
    When I open the document in Apache OpenOffice
    Then the Table of Contents should match the visual style of MS Word 2003
    And the jump function should work by performing a Ctrl+Click on a TOC entry
    And performing an update on the TOC should maintain the original formatting

    Examples:
      | Style  |
      | Formal |
