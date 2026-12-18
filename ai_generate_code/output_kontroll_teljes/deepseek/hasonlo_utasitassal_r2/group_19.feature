# Csoport: 19
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: Table and font formatting persistence across save and reopen

  Scenario: Set table first row as repeat heading and verify persistence in ODT
    Given AOO is open
    When I create a new writer document
    And I insert a table and set the first row as repeating heading
    And I save to ODT, close and reopen the document
    Then the table first row is a repeating heading
    And I close AOO

  Scenario Outline: Set different font names and verify persistence in ODT and DOC
    Given AOO is open
    When I create a new text document
    And I input some text, select some and set font name as "<fontname>"
    And I save to ODT, close and reopen the document
    Then the font name of the text is "<fontname>"
    When I save to DOC, close and reopen the document
    Then the font name of the text is "<fontname>"
    And I close AOO

    Examples:
      | fontname                        |
      | Times New Roman                 |
      | Arial Black                     |
      | Aharoni                         |
      | Agency FB                       |
      | Algerian                        |
      | Andalus                         |
      | Bodoni MT Black                 |
      | BatangChe                       |
      | Britannic Bold                  |
      | Cooper Black                    |
      | DaunPenh                        |
      | Estrangelo Edessa               |
      | Wingdings                       |
      | Rage Italic                     |
      | Symbol                          |
      | Tw Cen MT Condensed Extra Bold  |
      | Vivaldi                         |
      | SimSun                          |
      | Lucida Bright                   |

  Scenario: Set table name and verify persistence in ODT and DOC
    Given AOO is open
    When I create a new text document
    And I insert a table and set the table name
    And I save to ODT, close and reopen the document
    Then the table name matches the previously set name
    When I save to DOC, close and reopen the document
    Then the table name matches the previously set name
    And I close AOO
