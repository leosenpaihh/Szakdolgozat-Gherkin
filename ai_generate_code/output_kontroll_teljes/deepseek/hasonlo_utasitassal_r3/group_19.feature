# Csoport: 19
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: Table and text formatting persistence in AOO

  Scenario: Set table first row as repeat heading and verify after save and reopen
    Given AOO is opened
    When a new writer document is created
    And a table is inserted and the first row is set as repeating heading
    And the document is saved to odt, closed and reopened
    Then the table first row is repeat heading
    And AOO is closed

  Scenario Outline: Set different font names in a text document and verify persistence
    Given AOO is opened
    When a new text document is created
    And some text is input and selected with font name set to <fontname>
    And the document is saved to <format>, closed and reopened
    Then the font name of the text is <fontname>
    And AOO is closed

    Examples:
      | fontname                          | format |
      | Times New Roman                   | odt    |
      | Arial Black                       | odt    |
      | Aharoni                           | odt    |
      | Agency FB                         | odt    |
      | Algerian                          | odt    |
      | Andalus                           | odt    |
      | Bodoni MT Black                   | odt    |
      | BatangChe                         | odt    |
      | Britannic Bold                    | odt    |
      | Cooper Black                      | odt    |
      | DaunPenh                          | odt    |
      | Estrangelo Edessa                 | odt    |
      | Wingdings                         | odt    |
      | Rage Italic                       | odt    |
      | Symbol                            | odt    |
      | Tw Cen MT Condensed Extra Bold    | odt    |
      | Vivaldi                           | odt    |
      | SimSun                            | odt    |
      | Lucida Bright                     | odt    |
      | Times New Roman                   | doc    |
      | Arial Black                       | doc    |
      | Aharoni                           | doc    |
      | Agency FB                         | doc    |
      | Algerian                          | doc    |
      | Andalus                           | doc    |
      | Bodoni MT Black                   | doc    |
      | BatangChe                         | doc    |
      | Britannic Bold                    | doc    |
      | Cooper Black                      | doc    |
      | DaunPenh                          | doc    |
      | Estrangelo Edessa                 | doc    |
      | Wingdings                         | doc    |
      | Rage Italic                       | doc    |
      | Symbol                            | doc    |
      | Tw Cen MT Condensed Extra Bold    | doc    |
      | Vivaldi                           | doc    |
      | SimSun                            | doc    |
      | Lucida Bright                     | doc    |

  Scenario Outline: Set table name and verify persistence
    Given AOO is opened
    When a new text document is created
    And a table is inserted and a table name is set
    And the document is saved to <format>, closed and reopened
    Then the table name is the same as the setting
    And AOO is closed

    Examples:
      | format |
      | odt    |
      | doc    |
