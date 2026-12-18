# Csoport: 11
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html

Feature: Verify built-in TOC styles match MS Word 2003 appearance

Scenario Outline: Verify built-in TOC style appearance and functionality
  Given a document with a built-in TOC style "<style>" is opened
  When I check the TOC on the first page and compare it with MS Word 2003
  Then the TOC in AOO should be the same as in MS Word 2003
  And Ctrl+Click on a TOC entry should jump to the corresponding main content
  When I update the TOC
  Then the TOC after update should be the same as before update

Examples:
  | style          |
  | Fancy          |
  | Modern         |
  | Formal         |
  | From Template  |
  | Simple         |
  | Classic        |
  | Distinctive    |
