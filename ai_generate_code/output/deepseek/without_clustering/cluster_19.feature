# Cluster: 19
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-96_Table-RepeatHeading.html
Feature: Test table repeat heading functionality

Scenario: Set table first row as repeat heading and verify after save and reopen
  Given Open AOO
  When New a writer document
  Then new successfully
  When insert a table, and set table first row as repeating heading
  Then set successfully
  When save to odt, close and reopen to check the table heading
  Then the table first row is repeat heading as step2
  When close AOO
  Then close successfully

# Source: AOOTest-167_PureText-FontName.html
Feature: Test setting different font names in a text document and verifying persistence after saving and reopening

Scenario: Set multiple font names, save as ODT and DOC, close and reopen to verify font names
  Given AOO is open
  When a new text document is created
  Then the new text document is created successfully
  When some text is input and selected, and the font name is set to Times New Roman
  Then the font name is set successfully
  When step 2 is repeated 18 times and the font name is set to Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, DaunPenh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright
  Then the font names are set successfully
  When the document is saved to ODT, closed, and reopened to check the font names of the text
  Then the font names match the settings from steps 2 and 3
  When the document is saved to DOC, closed, and reopened to check the font names
  Then the font names match the settings from steps 2 and 3
  When AOO is closed
  Then AOO closes successfully

# Source: AOOTest-102_Table-TableName.html
Feature: Table name persistence

  Scenario Outline: Set table name and verify persistence across formats
    Given Open AOO
    When New a text document
    Then new successfully
    And insert a table and set table name
    Then setting successfully
    And save to odt, close and reopen to check the table name
    Then table name is same with step 2 setting
    And save to doc, close and reopen to check the table name
    Then table name is same with step 2 setting
    And close AOO
    Then close successfully

    Examples:
      | format |
      | odt    |
      | doc    |

