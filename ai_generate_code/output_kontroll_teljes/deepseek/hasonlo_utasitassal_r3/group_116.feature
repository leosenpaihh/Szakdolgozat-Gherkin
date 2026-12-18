# Csoport: 116
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-97_Table-Shadow.html

Feature: Table alignment, margin, and shadow settings in Writer

  Background:
    Given Open AOO

  Scenario: Test table alignment and margin with page
    When New a writer document
    Then new successfully
    When insert a table, and set table alignment as manual, table left, right, below, above spacing to page (if can)
    Then setting successfully
    When repeat step 2 for 5 times, and set table alignment as automatic, center, left, right, from left
    Then setting successfully
    When save to odt, close and reopen to check the table alignment and spacing to margin
    Then same with setting in step2&3
    When close AOO
    Then close successfully

  Scenario: Test table shadow settings
    When New a writer document
    Then new successfully
    When insert a table and set table shadow, include shadow width, shadow color, shadow location bottom right
    Then set successfully
    When repeat step 2 for 4 times, and set shadow location as bottom left, top right, top left, none
    Then set successfully
    When save to odt, close and reopen to check the tables shadow setting
    Then the tables setting is same with step2&3 setting
    When close AOO
    Then close successfully
