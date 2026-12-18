# Csoport: 116
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-97_Table-Shadow.html

Feature: Table Settings in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test set table alignment and margin with page
    When New a writer document
    Then new successfully
    And insert a table, and set table alignment as <alignment>, <spacing>
    Then setting successfully
    And repeat step 2 for <count> times, and set table alignment as <alignment2>, <alignment3>, <alignment4>, <alignment5>
    Then setting successfully
    And save to odt, close and reopen to check the table alignment and spacing to margin
    Then same with setting in step 2 & 3
    And close AOO
    Then close successfully

    Examples:
      | alignment   | spacing           | count | alignment2 | alignment3 | alignment4 | alignment5 |
      | manual      | left, right, below, above | 5     | automatic  | center     | left       | right      |

  Scenario Outline: Test set table shadow
    When New a writer document
    Then new successfully
    And insert a table and set table shadow, including shadow width, shadow color, shadow location <location>
    Then set successfully
    And repeat step 2 for <count> times, and set shadow location as <location2>, <location3>, <location4>, <location5>
    Then set successfully
    And save to odt, close and reopen to check the table's shadow setting
    Then the table's setting is same with step 2 & 3 setting
    And close AOO
    Then close successfully

    Examples:
      | location           | count | location2   | location3   | location4 | location5 |
      | bottom right       | 4     | bottom left  | top right   | top left  | none      |
