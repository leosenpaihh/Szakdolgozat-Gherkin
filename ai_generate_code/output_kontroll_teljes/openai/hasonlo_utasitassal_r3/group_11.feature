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

Feature: Verify Built-in TOC Styles Match MS Word 2003

  Background:
    Given I have access to the sample files

  Scenario Outline: Verify built-in TOC style <style>
    Given I load the sample file with <style> style
    When I check the TOC on the first page
    Then the TOC should match with MS Word 2003
    And the jump function should work well by using Ctrl+Click on TOC entry
    When I update the TOC
    Then the TOC after update should be the same as before update

  Examples:
    | style                     | sample file                                                 |
    | Fancy                     | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5 |
    | Modern                    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8 |
    | Formal                    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6 |
    | From Template             | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7 |
    | Simple                    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9 |
    | Classic                   | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=3 |
    | Distinctive               | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4 |
