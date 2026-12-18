# Csoport: 196
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Table Formatting

  Scenario: Set table content vertical alignment
    Given Open AOO
    And New a text document
    When insert a table and set table content vertical alignment as bottom
    And repeat step 2 for 2 times, and set table content vertical alignment as center, top
    And save to odt, close and reopen to check the table vertical alignment
    Then the vertical alignment is same with step 2 and 3
    When save to doc, close and reopen to check the table vertical alignment
    Then the vertical alignment is same with step 2 and 3
    And close AOO

  Scenario: Set table background with graphic
    Given Open AOO
    And New a writer document
    When insert a table and set a table background with graphic and set graphic location type as position_left bottom
    And repeat step 2 for 10 times and change graphic location as position_left middle, position_left top, position_middle middle, position_middle top, position_middle bottom, position_right top, position_right middle, position_right bottom, area, title every time
    And save to odt, close and reopen to check the 11 tables background graphic setting
    Then the tables background graphic setting is same with step 3
    And close AOO
