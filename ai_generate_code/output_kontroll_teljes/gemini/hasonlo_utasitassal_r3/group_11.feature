# Csoport: 11
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html

Feature: Built-in Table of Contents Style Verification

Scenario Outline: Verify Built-in TOC styles look the same as MS Word 2003
  Given a sample file at "<url>"
  When I check the TOC in the first page
  Then the TOC appearance should match the MS Word 2003 screenshot
  And performing Ctrl+Click on a TOC entry should jump to the corresponding main content
  When I update the TOC
  Then the TOC appearance should remain the same as it was before the update

  Examples:
    | style       | url                                                                                   |
    | Fancy       | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5     |
    | Modern      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8     |
    | Formal      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6     |
    | FromTemplate| http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7     |
    | Simple      | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9     |
    | Classic     |                                                                                       |
    | Distinctive | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4     |
