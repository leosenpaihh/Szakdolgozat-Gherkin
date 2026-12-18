# Csoport: 12
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-1993_Animation-Extrance-Fade_Effect.html

Feature: Validate AOO TOC Settings and Animation Effects

  Background:
    Given I have an Apache OpenOffice account

  Scenario Outline: Verify Built-in TOC styles and Animation Effect
    When I <action> on <context>
    Then <expected_result>

    Examples:
      | action                               | context                                                                         | expected_result                                     |
      | check the TOC in first page         | the TOC in AOO and MS Word 2003                                               | they are the same and Ctrl+Click works perfectly   |
      | update TOC                           | after making updates                                                            | the TOC is the same as before the update           |
      | open the sample document             | FFCMS2007FFCSD_Animation_Fade0010.pptx in MS PowerPoint 2007                | it opens successfully                               |
      | play the animation                   | using main menu (or press F5)                                                 | the animation displays the same in both applications |
      | open it in AOO                      | the same document                                                                | it can be opened successfully                        |
      | play it in AOO                      | using main menu (or press F5)                                                 | it displays the same animation effect                |
