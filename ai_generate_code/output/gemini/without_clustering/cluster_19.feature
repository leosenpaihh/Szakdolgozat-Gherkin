# Cluster: 19
# AI: GEMINI
# Tesztesetek száma: 3

# Source: AOOTest-96_Table-RepeatHeading.html
Feature: Table Repeat Heading

  Scenario: test set table first row as repeat heading
    Given New a writer document
    When insert a table,and set table first row as repeading heading
    And save to odt,close and reopen to check the table heading
    Then the table first row is repeat heading as step2
    And close AOO

# Source: AOOTest-167_PureText-FontName.html
Feature: Verify font name consistency across file formats in AOO

  Scenario: Test setting different font names and preserving them in ODT and DOC formats
    Given I open AOO
    When I create a new text document
    And I input some text and select some and set font name as "Times New Roman"
    And I set font name "Arial Black"
    And I set font name "Aharoni"
    And I set font name "Agency FB"
    And I set font name "Algerian"
    And I set font name "Andalus"
    And I set font name "Bodoni MT Black"
    And I set font name "BatangChe"
    And I set font name "Britannic Bold"
    And I set font name "Cooper Black"
    And I set font name "DaunPenh"
    And I set font name "Estrangelo Edessa"
    And I set font name "Wingdings"
    And I set font name "Rage Italic"
    And I set font name "Symbol"
    And I set font name "Tw Cen MT Condensed Extra Bold"
    And I set font name "Vivaldi"
    And I set font name "SimSun"
    And I set font name "Lucida Bright"
    And I save to odt, close and reopen to check the font name
    Then the font names should be the same as the settings
    And I save to doc, close and reopen to check the font name
    Then the font names should be the same as the settings
    And I close AOO

# Source: AOOTest-102_Table-TableName.html
Feature: Table Name Verification in AOO

  Background:
    Given I open AOO
    And I create a new text document

  Scenario Outline: Verify table name persistence across different formats
    Given I insert a table and set the table name
    When I save the document as "<format>"
    And I close and reopen the document
    Then the table name should remain the same as the initial setting
    And I close AOO

    Examples:
      | format |
      | odt    |
      | doc    |

