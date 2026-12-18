# Csoport: 196
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Table formatting and persistence

  Scenario: Set table content vertical alignment and verify persistence
    Given AOO is open
    When I create a new text document
    And I insert a table and set table content vertical alignment as bottom
    And I repeat the previous step 2 times setting vertical alignment as center and top
    And I save to odt, close and reopen to check the table content vertical alignment
    Then the vertical alignment matches the settings from the previous steps
    When I save to doc, close and reopen to check the table content vertical alignment
    Then the vertical alignment matches the settings from the previous steps
    And I close AOO

  Scenario: Set table background graphic and verify persistence
    Given AOO is open
    When I create a new writer document
    And I insert a table and set a table background with graphic and set graphic location type as position_left bottom
    And I repeat the previous step 10 times changing graphic location to position_left middle, position_left top, position_middle middle, position_middle top, position_middle bottom, position_right top, position_right middle, position_right bottom, area, and title each time
    And I save to odt, close and reopen to check the 11 tables background graphic settings
    Then the tables background graphic settings match the settings from the previous steps
    And I close AOO
