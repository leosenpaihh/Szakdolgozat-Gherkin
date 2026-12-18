# Csoport: 12
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-1993_Animation-Extrance-Fade_Effect.html

Feature: Document compatibility and animation effects verification

  Scenario Outline: Verify Built-in TOC styles match MS Word 2003
    Given a document with a Built-in TOC style set to "<style>"
    When I check the TOC on the first page
    Then the TOC appearance should match the MS Word 2003 screenshot
    And the jump function should work correctly by using Ctrl+Click on TOC entries
    When I update the TOC
    Then the TOC appearance should remain consistent with the pre-update state

    Examples:
      | style   |
      | Classic |

  Scenario: Verify OOXML Fade Entrance Animation effect support
    Given the sample document "FFCMS2007FFCSD_Animation_Fade0010.pptx" from the svn repository
    When I open the document in AOO
    Then the document should be opened successfully
    When I play the presentation via the main menu or F5
    Then the animation effect should be displayed the same as in MS PowerPoint 2007
