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

Feature: Verify Built-in TOC Styles

  Background: 
    Given a sample file

  Scenario Outline: Validate TOC styles against MS Word 2003
    Given a sample file with URL "<url>"
    When I check the TOC in the first page
    Then the TOC in AOO should be the same as that in MS Word 2003
    And the jump function should work well, allowing Ctrl+Click on TOC entry to jump to corresponding main content
    When I update the TOC
    Then the TOC after update should be the same as before update

  Examples:
    | url                                                                                 | style       |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5 | Fancy       |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8 | Modern      |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6 | Formal      |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7 | From Template|
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9 | Simple      |
    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4 | Distinctive  |
    |                                                                                     | Classic     |
