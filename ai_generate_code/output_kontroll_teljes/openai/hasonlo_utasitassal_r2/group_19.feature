# Csoport: 19
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: Document Formatting and Table Handling

  Background:
    Given Open AOO

  Scenario Outline: Test setting table first row as repeat heading
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    
    Examples:
      | action1                                      | result1                       |
      | New a writer document                        | new successfully              |
      | insert a table,and set table first row as repeating heading | set successfully              |
      | save to odt,close and reopen to check the table heading | the table first row is repeat heading as step2 |
      | close AOO                                   | close successfully            |

  Scenario Outline: Test setting different font names
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>
    When <action6>
    Then <result6>
    
    Examples:
      | action1                                      | result1                       |
      | new a text document                          | new successfully              |
      | input some text,select some and set font name as Times New Roman | setting successfully          |
      | repeat step 2 for 18 times,and set fontname as Arial Black,Aharoni,Agency FB,Algerian,Andalus,Bodoni MT Black,BatangChe,Britannic Bold,Cooper Black,DaunPenh,Estrangelo Edessa,Wingdings,Rage Italic,Symbol,Tw Cen MT Condensed Extra Bold,Vivaldi,SimSun,Lucida Bright | setting successfully          |
      | save to odt,close and reopen to check the fontname of text | same with setting in step2&3 |
      | save to doc,close and reopen to check the fontname | same with setting in step2&3 |
      | close AOO                                   | close successfully            |

  Scenario Outline: Test setting table name
    When <action1>
    Then <result1>
    When <action2>
    Then <result2>
    When <action3>
    Then <result3>
    When <action4>
    Then <result4>
    When <action5>
    Then <result5>
    
    Examples:
      | action1                                      | result1                       |
      | New a text document                          | new successfully              |
      | insert a table and set table name           | setting successfully          |
      | save to odt,close and reopen to check the table name | table name is same with step 2 setting |
      | save to doc,close and reopen to check the table name | table name is same with step 2 setting |
      | close AOO                                   | close successfully            |
