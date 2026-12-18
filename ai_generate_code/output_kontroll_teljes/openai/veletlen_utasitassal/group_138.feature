# Csoport: 138
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1939_Animation-Extrance-Boomerang_Effect.html
# Teszt: AOOTest-82_TOCSettings-CommentOnTOC.html

Feature: Check AOO functionality with PowerPoint and TOC settings

  Background:
    Given an apache.org account to download sample documents

  Scenario Outline: Verify animation effect in AOO and MS PowerPoint
    When I open the sample document "<sample_document>" in MS PowerPoint 2007
    And I play it using the main menu
    Then the animation effect is visible
    When I open the same document in AOO
    Then it can be opened successfully
    When I play it in AOO using the main menu
    Then the animation effect displays the same as in MS PowerPoint

    Examples:
      | sample_document                                             |
      | FFCMS2007FFCSD_Animation_Boomerang0010.pptx             |

  Scenario Outline: Verify TOC comments between AOO and MS Word
    Given I download the sample file locally
    When I start AOO and open the sample file
    Then the sample file is opened successfully
    When I check the TOC in the first page and compare it with that in MS Word 2003
    Then the TOC in AOO is the same as that in MS Word 2003
    When I save it as DOC format
    Then it is saved successfully
    When I close the new saved DOC file and repeat the process
    Then the results are the same
    When I reopen the new saved DOC file in MS Word 2003
    Then the TOC displays well, same as the original doc file
    When I open the original sample file in AOO Writer
    Then the sample file is opened successfully
    When I save it as ODT format and then close and reopen the new saved ODT file in AOO
    Then the TOC in AOO is the same as that in MS Word 2003

    Examples:
      | sample_file      |
      | original_sample  |
