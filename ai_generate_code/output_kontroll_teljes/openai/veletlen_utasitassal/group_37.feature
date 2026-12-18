# Csoport: 37
# Feltetel: veletlen_utasitassal
# AI: OPENAI
# Teszt: AOOTest-1933_Animation-Extrance-Random_Effect.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html

Feature: AOO Testing for OOXML and TOC Styles

  Background:
    Given I have an apache.org account
    And I have access to sample documents

  Scenario Outline: Check OOXML support with Random Entrance Animation Effect
    Given I open the sample document "<sample_document>" in MS PowerPoint 2007
    When I play it by main menu or press F5
    Then I see the animation effect as expected
    When I open "<sample_document>" in AOO
    Then it opens successfully
    When I play it by main menu or press F5 in AOO
    Then it displays the same animation effect as in MS PowerPoint

    Examples:
      | sample_document                                   |
      | FFCMS2007FFCSD_Animation_90.pptx                 |

  Scenario: Verify Built-in TOC styles match with MS Word 2003
    Given I have the sample file from "<sample_file>"
    When I check the TOC on the first page
    Then the TOC in AOO is the same as in MS Word 2003
    And the jump function works well
    When I update the TOC
    Then the TOC after the update is the same as before the update

    Examples:
      | sample_file                                                    |
      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6 |
