# Csoport: 11
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-69_TOCSettings-BuiltInFormat-Fancy.html
# Teszt: AOOTest-66_TOCSettings-BuiltInFormat-Modern.html
# Teszt: AOOTest-68_TOCSettings-BuiltInFormat-Formal.html
# Teszt: AOOTest-67_TOCSettings-BuiltInFormat-FromTemplate.html
# Teszt: AOOTest-71_TOCSettings-BuiltInFormat-Simple.html
# Teszt: AOOTest-63_TOCSettings-BuiltInFormat-Classic.html
# Teszt: AOOTest-70_TOCSettings-BuiltInFormat-Distinctive.html

Feature: Built-in TOC styles match MS Word 2003 appearance

  Scenario Outline: Verify built-in TOC style appearance, navigation, and update behavior
    Given a document with a "<style>" built-in TOC style is opened
    When the TOC on the first page is checked and compared with the MS Word 2003 screenshot
    Then the TOC in AOO looks the same as in MS Word 2003
    And Ctrl+Click on a TOC entry jumps to the corresponding main content
    When the TOC is updated
    Then the TOC after update is the same as before update

    Examples:
      | style          |
      | Fancy          |
      | Modern         |
      | Formal         |
      | From Template  |
      | Simple         |
      | Classic        |
      | Distinctive    |
