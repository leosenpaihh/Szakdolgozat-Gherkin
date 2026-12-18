# Csoport: 11
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html

Feature: Verify Built-in TOC Styles

  Background:
    Given a sample file URL 

  Scenario Outline: Verify Built-in TOC styles have the same appearance as MS Word 2003
    Given the test case "<test_case>"
    When I check the TOC in the first page
    Then it should be the same as the screenshot of TOC in MS Word 2003
    And the jump function should work well
    When I update the TOC
    Then the TOC after update should be the same as before update

  Examples:
    | test_case                                           | sample_file                                                        |
    | AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5 |
    | AOOTest-66_TOCSettings-BuiltInFormat-Modern.html    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8 |
    | AOOTest-68_TOCSettings-BuiltInFormat-Formal.html    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6 |
    | AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7 |
    | AOOTest-71_TOCSettings-BuiltInFormat-Simple.html     | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9 |
    | AOOTest-63_TOCSettings-BuiltInFormat-Classic.html     | No sample file                                                      |
    | AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html  | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4 |
