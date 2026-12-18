# Csoport: 116
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-97_Table-Shadow.html

Feature: Table Settings in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test Table Settings
    When New a writer document
    Then new successfully

    When insert a table and set <setting_description>
    Then set successfully

    When repeat step 2 for <times> times and set <additional_settings>
    Then set successfully

    When save to odt, close and reopen to check <check_description>
    Then the table's setting is same with previous settings

    When close AOO
    Then close successfully

  Examples:
    | setting_description                                            | times | additional_settings                           | check_description                                |
    | table alignment as manual, table left, right, below, above    | 5     | table alignment as automatic, center, left, right, from left |
    | table shadow, include shadow width, shadow color, shadow location_bottom right | 4     | shadow location as bottom left, top right, top left, none      | tables shadow setting                           |
