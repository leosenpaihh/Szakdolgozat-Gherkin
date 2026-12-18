# Cluster: 116
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Table Settings Validation

  Background:
    Given Open AOO

  Scenario Outline: Verify table settings and alignment
    When <action>
    Then <result>

  Examples:
    | action                                                                 | result                                                      |
    | New a writer document                                                  | new successfully                                           |
    | insert a table and set table alignment as manual, table left, right, below, above spacing to page | setting successfully                                       |
    | repeat step 2 for 5 times, and set table alignment as automatic, center, left, right, from left | setting successfully                                       |
    | save to odt, close and reopen to check the table alignment and spacing to margin | same with setting in step 2 & 3                          |
    | close AOO                                                             | close successfully                                         |

  Scenario Outline: Verify table shadow settings
    When <action>
    Then <result>

  Examples:
    | action                                                                 | result                                                      |
    | New a writer document                                                  | new successfully                                           |
    | insert a table and set table shadow, include shadow width, shadow color, shadow location_bottom right | set successfully                                          |
    | repeat step 2 for 4 times, and set shadow location as bottom left, top right, top left, none | set successfully                                          |
    | save to odt, close and reopen to check the tables shadow setting      | the tables setting is same with step 2 & 3 setting       |
    | close AOO                                                             | close successfully                                         |