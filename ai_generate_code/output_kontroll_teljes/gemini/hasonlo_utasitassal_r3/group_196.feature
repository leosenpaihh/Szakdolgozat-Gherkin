# Csoport: 196
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Table formatting in AOO

  Background:
    Given Open AOO

  Scenario Outline: Table content vertical alignment
    Given New a text document
    When insert a table and set table content vertical alignment as <alignment>
    And save to <format>, close and reopen to check the table content vertical alignment
    Then the table vertical alignment should be same with settings
    And close AOO

    Examples:
      | alignment | format |
      | bottom    | odt    |
      | center    | odt    |
      | top       | odt    |
      | bottom    | doc    |
      | center    | doc    |
      | top       | doc    |

  Scenario Outline: Table background graphic settings
    Given New a writer document
    When insert a table and set a table background with graphic as <location>
    And save to odt, close and reopen to check the table background graphic
    Then the tables background graphic setting is same with settings
    And close AOO

    Examples:
      | location              |
      | position_left bottom  |
      | position_left middle  |
      | position_left top     |
      | position_middle middle|
      | position_middle top   |
      | position_middle bottom|
      | position_right top    |
      | position_right middle |
      | position_right bottom |
      | area                  |
      | title                 |
