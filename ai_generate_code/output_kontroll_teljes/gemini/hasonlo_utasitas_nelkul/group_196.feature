# Csoport: 196
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Table Content Formatting in AOO

  Background:
    Given I open AOO

  Scenario: AOOTest-103 Table Content Vertical Alignment
    Given I create a new text document
    When I insert a table and set table content vertical alignment as bottom
    And I repeat the setting for center and top vertical alignment
    And I save the document as odt, close and reopen to check the table content vertical alignment
    And I save the document as doc, close and reopen to check the table content vertical alignment
    Then the vertical alignment settings are preserved
    And I close AOO

  Scenario Outline: AOOTest-94 Table Background Graphic
    Given I create a new writer document
    When I insert a table and set a table background graphic with location <location>
    And I save the document as odt, close and reopen to check the table background graphic
    Then the table background graphic setting is preserved
    And I close AOO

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
