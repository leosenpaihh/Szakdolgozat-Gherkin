# Cluster: 19
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Document Formatting and Table Settings

  Background:
    Given Open AOO

  Scenario Outline: Test document formatting and table settings
    When <action>
    Then <result>
    
    Examples:
      | action                                                                 | result                                   |
      | New a writer document                                                   | new successfully                         |
      | insert a table, and set table first row as repeating heading           | set successfully                         |
      | save to odt, close and reopen to check the table heading               | the table first row is repeat heading as step2 |
      | close AOO                                                               | close successfully                       |
      | New a text document                                                     | new successfully                         |
      | input some text, select some and set font name as Times New Roman      | setting successfully                     |
      | repeat step 2 for 18 times, and set font name as Arial Black, Aharoni, Agency FB, Algerian, Andalus, Bodoni MT Black, BatangChe, Britannic Bold, Cooper Black, DaunPenh, Estrangelo Edessa, Wingdings, Rage Italic, Symbol, Tw Cen MT Condensed Extra Bold, Vivaldi, SimSun, Lucida Bright | setting successfully |
      | save to odt, close and reopen to check the font name                  | same with setting in step 2 & 3         |
      | save to doc, close and reopen to check the font name                  | same with setting in step 2 & 3         |
      | close AOO                                                               | close successfully                       |
      | insert a table and set table name                                      | setting successfully                     |
      | save to odt, close and reopen to check the table name                 | table name is same with step 2 setting  |
      | save to doc, close and reopen to check the table name                 | table name is same with step 2 setting  |