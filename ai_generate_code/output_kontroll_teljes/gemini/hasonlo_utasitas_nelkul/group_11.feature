# Csoport: 11
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html

Feature: Verify Built-in Table of Contents (TOC) styles compatibility with MS Word 2003

Scenario Outline: Verify Built-in TOC style appearance and functionality
  Given a sample document with "<Style>" TOC format at "<URL>"
  When I compare the TOC in the document with the MS Word 2003 reference screenshot
  Then the TOC in AOO should look the same as the MS Word 2003 version
  And Ctrl+Click on a TOC entry should jump to the corresponding content
  When I update the TOC
  Then the TOC should remain the same as it was before the update

  Examples:
    | Style          | URL                                                                                                    |
    | Fancy          | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=5                      |
    | Modern         | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=8                      |
    | Formal         | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=6                      |
    | From Template  | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=7                      |
    | Simple         | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=9                      |
    | Classic        |                                                                                                        |
    | Distinctive    | http://aootesting.adfinis-sygroup.org/lib/attachments/attachmentdownload.php?id=4                      |
