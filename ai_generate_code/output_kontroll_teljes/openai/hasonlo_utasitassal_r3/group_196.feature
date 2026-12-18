# Csoport: 196
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Table Content Alignment and Background Graphic

  Background:
    Given Open Aoo

  Scenario Outline: Set table content vertical alignment
    When New a text document
    Then new successfully
    When insert a table and set table content vertical alignment as <alignment>
    Then setting successfully
    When repeat step 2 for 2 times, and set table content vertical alignment as <alignment2>
    Then setting successfully
    When save to odt, close and reopen to check the table vertical alignment
    Then same with previous steps
    When save to doc, close and reopen to check the table vertical alignment
    Then same with previous steps
    When close AOO
    Then close successfully

    Examples:
      | alignment | alignment2  |
      | bottom     | center       |
      | bottom     | top          |

  Scenario Outline: Set table background with graphic
    When New a writer document
    Then new successfully
    When insert a table, and set a table background with graphic, and set graphic location type as <position>
    Then setting successfully
    When repeat step 2 for 10 times and change graphic location as <position2>
    Then setting successfully
    When save to odt, close and reopen to check the tables background graphic setting
    Then the tables background graphic setting is same with previous steps
    When close AOO
    Then close successfully

    Examples:
      | position               | position2                       |
      | position_left bottom   | position_left middle            |
      | position_left middle    | position_left top               |
      | position_middle middle  | position_middle top             |
      | position_middle bottom  | position_right top              |
      | position_right middle   | position_right bottom           |
