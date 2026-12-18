# Csoport: 196
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Table Content and Background Graphic Settings

  Background: 
    Given Open Aoo

  Scenario: Set table content vertical alignment
    When New a text document
    Then new successfully
    When insert a table and set table content vertical alignment as bottom
    Then setting successfully
    When repeat step 2 for 2 times, and set table content vertical alignment as center, top
    Then setting successfully
    When save to odt, close and reopen to check the table vertical alignment
    Then same with step 2 & 3
    When save to doc, close and reopen to check the table vertical alignment
    Then same with step 2 & 3
    When close AOO
    Then close successfully

  Scenario: Set table background with graphic
    When New a writer document
    Then new successfully
    When insert a table, and set a table background with graphic, and set graphic location type as position_left bottom
    Then setting successfully
    When repeat step 2 for 10 times and change graphic location as position_left middle, position_left top, position_middle middle, position_middle top, position_middle bottom, position_right top, position_right middle, position_right bottom, area, title every time
    Then setting successfully
    When save to odt, close and reopen to check the 11 tables background graphic setting
    Then the tables background graphic setting is same with step 3
    When close AOO
    Then close successfully
