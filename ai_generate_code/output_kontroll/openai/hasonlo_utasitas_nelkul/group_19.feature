# Csoport: 19
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: AOO Test Cases

  Background:
    Given Open AOO

  Scenario: Test set table first row as repeat heading
    When New a writer document
    Then new successfully
    When insert a table and set table first row as repeating heading
    Then set successfully
    When save to odt, close and reopen to check the table heading
    Then the table first row is repeat heading as step 2
    When close AOO
    Then close successfully

  Scenario: Test set different font name
    When new a text document
    Then new successfully
    When input some text, select some and set font name as Times New Roman
    Then setting successfully
    And repeat step 2 for 18 times and set font name as Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, DaunPenh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright
    Then setting successfully
    When save to odt, close and reopen to check the font name of text
    Then same with setting in step 2 & 3
    When save to doc, close and reopen to check the font name
    Then same with setting in step 2 & 3
    When close AOO
    Then close successfully

  Scenario: Test set table name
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
