# Csoport: 171
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-93_Table-Background_color.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-95_Table-Border.html

Feature: Table Settings in AOO

  Background: 
    Given Open AOO

  Scenario Outline: Set table property and verify
    When <action>
    Then <result>
    
    Examples:
      | action                                                      | result                                             |
      | New a writer document                                       | New successfully                                  |
      | Insert a table and set table background color              | table background color is setting successfully     |
      | save to odt, close and reopen, check the table background  | the table backcolor is same with step 2          |
      | Close AOO                                                  | Close successfully                                 |
      
      | action                                                      | result                                             |
      | New a writer document                                       | a text document is newed successfully             |
      | Insert a table                                            | Inserted successfully                              |
      | set table first row height and check off autoheight       | setting successfully                               |
      | save to odt, close and reopen the odt document             | can save, close and reopen                        |
      | check the table first row height setting                   | the table row height is same with step 2 setting, and autoheight is not checked. |
      | close AOO                                                  | close successfully                                 |
    
      | action                                                      | result                                             |
      | New a writer document                                       | New successfully                                  |
      | insert table and set table border                           | setting successfully                               |
      | save to odt, close and reopen to check the table border    | the table border setting is same with step 2 setting|
      | close AOO                                                  | close successfully                                 |
