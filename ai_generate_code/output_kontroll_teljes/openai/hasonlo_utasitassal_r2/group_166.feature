# Csoport: 166
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-101_Table-TableBorderSpacingtoContent.html
# Teszt: AOOTest-104_Table-Insert_Break.html
# Teszt: AOOTest-180_PureText-Insert_in_Table.html
# Teszt: AOOTest-100_Table-Cell_Protect.html

Feature: Table Operations in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test table operations
    When New a writer document
    Then <new_document_status>
    When <table_operation>
    Then <table_setting_status>
    When <save_format_1>
    Then <check_format_status_1>
    When <save_format_2>
    Then <check_format_status_2>
    When Close AOO
    Then close successfully

  Examples:
    | new_document_status | table_operation                                                        | table_setting_status                   | save_format_1                                             | check_format_status_1                             | save_format_2                                             | check_format_status_2                             |
    | new successfully     | Insert a table, set all table cell border spacing to content         | setting successfully                    | Save to odt, close and reopen to check the table cell border spacing to content | setting as step 2                               | Save to doc, close and reopen to check the table cell spacing to content | setting as step 2                               |
    | new successfully     | Insert a table, and insert column break after table                  | setting successfully                    | Save to odt, close and reopen to check the inserted break for table | same with step 2 & 3                            | Save to doc, close and reopen to check the inserted break for table | same with step 2 & 3                            |
    | new successfully     | Insert a table and input some text in table cell                    | setting successfully                    | Save to odt, close and reopen to check text in table   | same with setting in step 2                      | Save to doc, close and reopen to check text in table     | same with setting in step 2                      |
    | new successfully     | Insert a table, and set all table cell protect                       | setting successfully                    | Save to odt, close and reopen to check table cell protect | setting as step 2                               | Save to doc, close and reopen to check table cell protect | setting as step 2                               |
