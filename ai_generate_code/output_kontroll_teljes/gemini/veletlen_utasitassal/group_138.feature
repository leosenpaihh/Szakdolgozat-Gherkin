# Csoport: 138
# Feltetel: veletlen_utasitassal
# AI: GEMINI
# Teszt: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html

Feature: Document compatibility and animation support in AOO

  Scenario: Verify Boomerang entrance animation effect in OOXML documents
    Given I have access to the sample document FFCMS2007FFCSD_Animation_Boomerang0010.pptx
    When I open the document in AOO Impress
    Then it should open successfully
    And playing the animation should display the same effect as seen in MS PowerPoint 2007

  Scenario Outline: Verify Table of Contents (TOC) behavior and comment persistence
    Given I have a sample document with a TOC
    When I perform <action>
    Then the result should be <expected_result>

    Examples:
      | action                                                                     | expected_result                                              |
      | Start AOO and open sample file                                             | Sample file was opened successfully                          |
      | Check the TOC in first page against MS Word 2003                           | TOC in AOO is same as that in MS Word 2003                   |
      | Save file as DOC format                                                    | Save as successfully                                         |
      | Close and reopen the saved DOC file in AOO                                 | Same result as corresponding steps                           |
      | Reopen the new saved DOC file in MS Word 2003                             | TOC display well same as original doc file in MS Word 2003   |
      | Open original sample file in AOO writer                                    | Sample file was opened successfully                          |
      | Save file as ODT format then close and reopen the new saved ODT file in AOO | TOC in AOO is same as that in MS Word 2003                   |
