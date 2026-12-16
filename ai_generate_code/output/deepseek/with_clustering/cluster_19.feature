# Cluster: 19
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Table and text formatting persistence in AOO Writer

  Background:
    Given AOO is open

  Scenario Outline: Repeat heading table persistence in ODT
    When I create a new writer document
    And I insert a table and set its first row as repeating heading
    And I save the document as <format>, close and reopen it
    Then the table first row is repeat heading

    Examples:
      | format |
      | odt    |

  Scenario Outline: Font name persistence across formats
    When I create a new text document
    And I input some text, select some and set font name as Times New Roman
    And I repeat the font name setting 18 times with Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, DaunPenh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright
    And I save the document as <format>, close and reopen it
    Then the font name of text is same as the settings

    Examples:
      | format |
      | odt    |
      | doc    |

  Scenario Outline: Table name persistence across formats
    When I create a new text document
    And I insert a table and set table name
    And I save the document as <format>, close and reopen it
    Then the table name is same as the setting

    Examples:
      | format |
      | odt    |
      | doc    |

  Scenario: Close AOO after all tests
    When I close AOO
    Then AOO is closed successfully