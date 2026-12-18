# Csoport: 116
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-97_Table-Shadow.html

Feature: Table Formatting Tests

  Background:
    Given Open AOO

  Scenario: Test Table Alignment and Margin with Page
    When New a writer document
    Then new successfully
    When insert a table and set table alignment as manual, table left, right, below, above spacing to page
    Then setting successfully
    When repeat step 2 for 5 times and set table alignment as automatic, center, left, right, from left
    Then setting successfully
    When save to odt, close and reopen to check the table alignment and spacing to margin
    Then same with setting in step 2 & 3
    When close AOO
    Then close successfully

  Scenario: Test Table Shadow
    When New a writer document
    Then new successfully
    When insert a table and set table shadow, include shadow width, shadow color, shadow location_bottom right
    Then set successfully
    When repeat step 2 for 4 times and set shadow location as bottom left, top right, top left, none
    Then set successfully
    When save to odt, close and reopen to check the table's shadow setting
    Then the table's setting is same with step 2 & 3 setting
    When close AOO
    Then close successfully
