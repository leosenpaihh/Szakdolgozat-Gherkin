# Csoport: 166
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-104_Table-Insert_Break.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-100_Table-Cell_Protect.html

Feature: Table Operations in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test table operations
    When <action>
    Then <result>
    And <next_action>
    Then <next_result>
    And <save_format>
    Then <save_check>
    And Close AOO

  Examples:
    | action                                                                                          | result              | next_action                                                                                       | next_result                     | save_format                                  | save_check                       |
    | New a writer document                                                                          | new successfully     | insert a table, set all table cell border spacing to content                                     | setting successfully            | save to odt, close and reopen to check the table cell border spacing to content | setting as step2                |
    | New a writer document                                                                          | new successfully     | Insert a table, and insert column break after table                                              | setting successfully            | save to odt, close and reopen to check the inserted break for table             | same with step2&3               |
    | New a writer document                                                                          | new successfully     | insert a table and input some text in table cell                                                 | setting successfully            | save to odt, close and reopen to check the text in table                          | same with setting in step 2      |
    | New a writer document                                                                          | new successfully     | insert a table, and set all table cell protect                                                   | setting successfully            | save to odt, close and reopen to check table cell protect setting                 | setting as step2                |
