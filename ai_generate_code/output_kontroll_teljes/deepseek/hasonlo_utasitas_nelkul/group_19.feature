# Csoport: 19
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: Table and text formatting persistence tests

  Scenario: Test set table first row as repeat heading
    Given open AOO
    When New a writer document
    Then new successfully
    When insert a table,and set table first row as repeading heading
    Then set successfully
    When save to odt,close and reopen to check the table heading
    Then the table first row is repeat heading as step2
    When close AOO
    Then close successfully

  Scenario: Test set different fontname
    Given open AOO
    When new a text document
    Then new successfully
    When input some text,select some and set font name as Times New Roman
    Then setting successfully
    When repeat step 2 for 18 times,and set fontname as Arial Black,Aharoni,Agency FB,Algerian,Andalus,Bodoni MT Black,BatangChe,Britannic Bold,Cooper Black,DaunPenh,Estrangelo Edessa,Wingdings,Rage Italic,Symbol,Tw Cen MT Condensed Extra Bold,Vivaldi,SimSun,Lucida Bright
    Then setting successfully
    When save to odt,close and reopen to check the fontname of text
    Then same with setting in step2&3
    When save to doc,close and reopen to check the fontname
    Then same with setting in step2&3
    When close AOO
    Then close siccessfully

  Scenario: Set table name
    Given Open AOO
    When New a text document
    Then new successfully
    When insert a table and set table name
    Then setting successfully
    When save to odt,close and reopen to check the table name
    Then table name is same with step 2 setting
    When save to doc,close and reopen to check the table name
    Then table name is same with step 2 setting
    When close AOO
    Then close successfully
