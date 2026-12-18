# Csoport: 37
# Feltetel: veletlen_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-1933_Animation-Extrance-Random_Effect.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html

Feature: OOXML Compatibility Testing

  Scenario: AOOTest-1933 Check OOXML MS PowerPoint support with Random Entrance Animation Effect
    Given I have an apache.org account to access sample documents
    When I open the sample document FFCMS2007FFCSD_Animation_90.pptx in MS PowerPoint 2007
    And I play the animation effect
    And I open the same document in AOO
    Then it opens successfully
    And playing it in AOO Impress displays the same animation effect as in MS PowerPoint

  Scenario: AOOTest-68 Verify Built-in TOC styles look consistent with MS Word 2003
    Given a sample file located at http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6
    When I check the TOC in the first page of the document
    Then the TOC in AOO appears the same as in MS Word 2003
    And the jump function works by performing a Ctrl+Click on a TOC entry
    When I update the TOC
    Then the TOC after update remains the same as before update
