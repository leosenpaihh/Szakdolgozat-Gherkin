# Csoport: 11
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html

Feature: Verify Built-in TOC styles

  Background:
    Given A sample file is available for testing

  Scenario Outline: Verify TOC styles against MS Word 2003 
    Given I have the sample file "<SampleFile>"
    When I check the TOC in the first page
    Then the TOC should match the appearance in MS Word 2003
    And the jump function should work correctly

    Examples:
      | SampleFile                                                                 |
      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5  |
      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8  |
      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6  |
      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7  |
      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9  |
      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4  |

  Scenario Outline: Update TOC 
    Given I have updated the TOC
    Then the TOC after update should be the same as before the update

    Examples:
      |  |
      |  |
