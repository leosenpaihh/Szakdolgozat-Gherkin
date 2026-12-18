# Cluster: 166
# AI: OPENAI
# Tesztesetek száma: 4

Feature: Table Operations in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test various operations on tables
    When <operation>
    Then <result>
    And <check_odt>
    And <check_doc>
    And Close AOO

  Examples: 
    | operation                                                                   | result         | check_odt                                                 | check_doc                                                  |
    | New a writer document                                                       | new successfully | save to odt, close and reopen to check <check_odt>     | save to doc, close and reopen to check <check_doc>       |
    | Insert a table, set all table cell border spacing to content               | setting successfully | save to odt, close and reopen to check table cell spacing to content | save to doc, close and reopen to check table cell spacing to content |
    | Insert a table, and insert column break after table                         | setting successfully | save to odt, close and reopen to check the inserted break | save to doc, close and reopen to check the inserted break |
    | Insert a table and input some text in table cell                           | setting successfully | save to odt, close and reopen to check text in table    | save to doc, close and reopen to check text in table     |
    | Insert a table, and set all table cell protect                              | setting successfully | save to odt, close and reopen to check table cell protect | save to doc, close and reopen to check table cell protect |