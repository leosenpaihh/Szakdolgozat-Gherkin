# Csoport: 11
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html

Feature: Verify Built-in TOC Styles against MS Word 2003

  Background: 
    Given a sample file URL 

  Scenario Outline: Verify Built-in TOC styles
    Given the sample file "<sample_file>"
    When I check the TOC on the first page
    And I compare it with the TOC in MS Word 2003
    Then the TOC in AOO is the same as in MS Word 2003
    And the jump function works well

  Examples:
    | sample_file                                                                 |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4  |

  Scenario Outline: Update TOC
    Given the sample file "<sample_file>"
    When I update the TOC
    Then the TOC after update is the same as before update

  Examples:
    | sample_file                                                                 |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9  |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4  |
