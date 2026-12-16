# Cluster: 19
# AI: OPENAI
# Tesztesetek száma: 3

# Source: AOOTest-96_Table-RepeatHeading.html
Feature: Table Repeat Heading

  Background:
    Given the user has opened AOO

  Scenario: Set the first row of a table as a repeat heading
    When the user creates a new writer document
    Then the operation should be successful
    When the user inserts a table and sets the first row as a repeating heading
    Then the operation should be successful
    When the user saves the document as ODT, closes it, and reopens to check the table heading
    Then the table first row should be a repeat heading
    When the user closes AOO
    Then the operation should be successful

# Source: AOOTest-167_PureText-FontName.html
Feature: Test Different Font Names in AOO

  Background:
    Given open AOO

  Scenario: Set and verify different font names
    When I create a new text document
    Then new successfully

    When I input some text, select some and set font name as Times New Roman
    Then setting successfully

    When I repeat the previous step 18 times and set font names as Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, DaunPenh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright
    Then setting successfully

    When I save to odt, close and reopen to check the font name of text
    Then it should be the same as the settings in the previous steps

    When I save to doc, close and reopen to check the font name
    Then it should be the same as the settings in the previous steps

    When I close AOO
    Then close successfully

# Source: AOOTest-102_Table-TableName.html
Feature: Table Name Management in AOO

  Background:
    Given Open AOO

  Scenario: Set and verify table name
    When New a text document
    Then new successfully
    When insert a table and set table name
    Then setting successfully
    When save to odt, close and reopen to check the table name
    Then table name is same with step 2 setting
    When save to doc, close and reopen to check the table name
    Then table name is same with step 2 setting
    When close AOO
    Then close successfully

