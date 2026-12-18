# Csoport: 19
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: AOO Table and Font Properties Validation

  Background:
    Given I open AOO

  Scenario: Verify table repeat heading functionality
    Given I create a new writer document
    When I insert a table and set the first row as a repeat heading
    And I save the document as ODT
    And I close and reopen the document
    Then the table first row should be a repeat heading

  Scenario Outline: Verify font name consistency
    Given I create a new text document
    When I input text and set font name to "<font_name>"
    And I save the document as "<format>"
    And I close and reopen the document
    Then the font name should be "<font_name>"
    Examples:
      | font_name | format |
      | Times New Roman | odt |
      | Arial Black | odt |
      | Aharoni | odt |
      | Agency FB | odt |
      | Algerian | odt |
      | Andalus | odt |
      | Bodoni MT Black | odt |
      | BatangChe | odt |
      | Britannic Bold | odt |
      | Cooper Black | odt |
      | DaunPenh | odt |
      | Estrangelo Edessa | odt |
      | Wingdings | odt |
      | Rage Italic | odt |
      | Symbol | odt |
      | Tw Cen MT Condensed Extra Bold | odt |
      | Vivaldi | odt |
      | SimSun | odt |
      | Lucida Bright | odt |
      | Times New Roman | doc |
      | Arial Black | doc |
      | Aharoni | doc |
      | Agency FB | doc |
      | Algerian | doc |
      | Andalus | doc |
      | Bodoni MT Black | doc |
      | BatangChe | doc |
      | Britannic Bold | doc |
      | Cooper Black | doc |
      | DaunPenh | doc |
      | Estrangelo Edessa | doc |
      | Wingdings | doc |
      | Rage Italic | doc |
      | Symbol | doc |
      | Tw Cen MT Condensed Extra Bold | doc |
      | Vivaldi | doc |
      | SimSun | doc |
      | Lucida Bright | doc |

  Scenario: Verify table name persistence
    Given I create a new text document
    When I insert a table and set the table name
    And I save the document as ODT
    And I close and reopen the document
    Then the table name should match the original setting
    And I save the document as DOC
    And I close and reopen the document
    Then the table name should match the original setting
