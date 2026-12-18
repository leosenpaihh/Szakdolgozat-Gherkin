# Csoport: 19
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: Table and Font Settings in AOO

  Background: 
    Given Open AOO

  Scenario: Test set table first row as repeat heading
    When New a writer document
    Then new successfully
    And insert a table and set table first row as repeating heading
    Then set successfully
    And save to odt
    And close and reopen to check the table heading
    Then the table first row is repeat heading as step 2
    And close AOO
    Then close successfully

  Scenario: Test set different font name
    When new a text document
    Then new successfully
    And input some text, select some and set font name as Times New Roman
    Then setting successfully
    And repeat step 2 for 18 times and set font name as Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, Daun Penh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright
    Then setting successfully
    And save to odt
    And close and reopen to check the font name of text
    Then same with setting in step 2 & 3
    And save to doc
    And close and reopen to check the font name
    Then same with setting in step 2 & 3
    And close AOO
    Then close successfully

  Scenario: Test set table name
    When New a text document
    Then new successfully
    And insert a table and set table name
    Then setting successfully
    And save to odt
    And close and reopen to check the table name
    Then table name is same with step 2 setting
    And save to doc
    And close and reopen to check the table name
    Then table name is same with step 2 setting
    And close AOO
    Then close successfully
