# Cluster: 171
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Table Settings

  Background:
    Given Open AOO

  Scenario Outline: Test table settings
    When <action>
    Then <result>

  Examples:
    | action                                                                                                  | result                                              |
    | New a writer document                                                                                  | New successfully                                   |
    | Insert a table and set table background color                                                          | table background color is setting successfully      |
    | save to odt, close and reopen, check the table background                                               | the table backcolor is same with previous step     |
    | Close AOO                                                                                              | Close successfully                                 |

    | action                                                                                                  | result                                              |
    | New a writer document                                                                                  | a text document is newed successfully              |
    | Insert a table                                                                                          | Inserted successfully                               |
    | set table first row height and check off autoheight                                                   | setting successfully                                |
    | save to odt, close and reopen the odt document                                                         | can save, close and reopen                         |
    | check the table first row height setting                                                                | the table row height is same with previous step and autoheight is not checked |
    | close AOO                                                                                              | close successfully                                 |

    | action                                                                                                  | result                                              |
    | New a writer document                                                                                  | New successfully                                   |
    | insert table and set table border topline, bottomline, leftline, rightline, horizontalline, vertical line, include line color, line style | setting successfully                                |
    | save to odt, close and reopen to check the table border setting                                        | the table border setting is same with previous step |
    | close AOO                                                                                              | close successfully                                 |