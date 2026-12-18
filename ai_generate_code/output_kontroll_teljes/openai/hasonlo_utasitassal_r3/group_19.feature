# Csoport: 19
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: AOO Testing

  Background:
    Given Open AOO

  Scenario Outline: Test table settings
    Given New a writer document
    When <action>
    Then <result>
  
  Examples:
    | action                                                                           | result                                    |
    | insert a table, and set table first row as repeating heading                   | set successfully                          |
    | save to odt, close and reopen to check the table heading                       | the table first row is repeat heading as step 2 |
    | close AOO                                                                       | close successfully                        |

  Scenario Outline: Test font name settings
    Given new a text document
    When <action>
    Then <result>
  
  Examples:
    | action                                                                                                                    | result                                        |
    | input some text, select some and set font name as Times New Roman                                                        | setting successfully                         |
    | repeat step 2 for 18 times, and set font name as Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, DaunPenh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright | setting successfully                           |
    | save to odt, close and reopen to check the font name of text                                                              | same with setting in step 2 & 3              |
    | save to doc, close and reopen to check the font name                                                                      | same with setting in step 2 & 3              |
    | close AOO                                                                                                                 | close successfully                             |

  Scenario Outline: Test table name settings
    Given New a text document
    When <action>
    Then <result>
  
  Examples:
    | action                                            | result                                          |
    | insert a table and set table name               | setting successfully                            |
    | save to odt, close and reopen to check the table name | table name is same with step 2 setting        |
    | save to doc, close and reopen to check the table name  | table name is same with step 2 setting        |
    | close AOO                                       | close successfully                              |
