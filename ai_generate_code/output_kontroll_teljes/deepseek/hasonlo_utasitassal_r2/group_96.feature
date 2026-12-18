# Csoport: 96
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-1899_Comments_hyperlink.html
# Teszt: AOOTest-1898_Comments_table.html
# Teszt: AOOTest-1780_Column_Break.html
# Teszt: AOOTest-1782_Section_Break.html
# Teszt: AOOTest-1900_Comments_paragraph_alignment.html

Feature: OOXML MS Word support in AOO

  Scenario Outline: Check OOXML MS Word support for <feature>
    Given sample documents for <feature> are available from svn
    When the sample documents are opened in MS Word 2007
    And the sample documents are opened in AOO
    Then the documents can be opened successfully in AOO
    And the <feature> display in AOO Writer is the same as in MS Word

    Examples:
      | feature             |
      | Comments hyperlink  |
      | Comments table      |
      | Column break        |
      | Section break       |
      | Comments paragraph alignment |
