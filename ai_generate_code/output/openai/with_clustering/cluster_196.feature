# Cluster: 196
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Table Content and Background Settings

  Background:
    Given Open Aoo

  Scenario Outline: Setting table content vertical alignment
    When <action>
    Then <result>

    Examples:
      | action                                                                                                    | result                                  |
      | New a text document                                                                                      | new successfully                       |
      | Insert a table and set table content vertical alignment as bottom                                        | setting successfully                   |
      | Repeat step 2 for 2 times, and set table content vertical alignment as center, top                       | setting successfully                   |
      | Save to odt, close and reopen to check the table vertical alignment                                       | same with step 2 & 3                  |
      | Save to doc, close and reopen to check the table vertical alignment                                       | same with step 2 & 3                  |
      | Close AOO                                                                                               | close successfully                     |

  Scenario Outline: Setting table background with graphic
    When <action>
    Then <result>

    Examples:
      | action                                                                                                        | result                                  |
      | New a writer document                                                                                        | new successfully                       |
      | Insert a table, set a table background with graphic, and set graphic location type as position_left bottom   | setting successfully                   |
      | Repeat step 2 for 10 times and change graphic location as position_left middle, position_left top, position_middle middle, position_middle top, position_middle bottom, position_right top, position_right middle, position_right bottom, area, title every time. | setting successfully                   |
      | Save to odt, close and reopen to check the 11 tables background graphic setting                              | the tables background graphic setting is same with step 3 |
      | Close AOO                                                                                                   | close successfully                     |