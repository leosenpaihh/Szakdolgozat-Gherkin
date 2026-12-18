# Csoport: 116
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-97_Table-Shadow.html

Feature: Table formatting and persistence

  Scenario: Table alignment and margin with page
    Given AOO is open
    When I create a new writer document
    And I insert a table and set table alignment as manual, table left, right, below, above spacing to page if possible
    And I repeat inserting tables and setting alignment as automatic, center, left, right, from left 5 times
    And I save to odt, close and reopen the document
    Then the table alignment and spacing to margin is the same as the previous settings
    And I close AOO

  Scenario: Table shadow
    Given AOO is open
    When I create a new writer document
    And I insert a table and set table shadow with shadow width, shadow color, shadow location bottom right
    And I repeat inserting tables and setting shadow location to bottom left, top right, top left, none 4 times
    And I save to odt, close and reopen the document
    Then the table shadow settings are the same as the previous settings
    And I close AOO
