# Csoport: 116
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
# Teszt: AOOTest-97_Table-Shadow.html

Feature: Table Formatting in AOO Writer

  Scenario: AOOTest-98 Table Alignment and Margin with Page
    Given AOO is open
    When I create a new writer document
    And I insert a table and set table alignment as manual, left, right, above, and below spacing to page
    And I repeat the setting for 5 times with alignment set to automatic, center, left, right, and from left
    And I save the document to odt format
    And I close and reopen the document
    Then the table alignment and margin spacing should be the same as the original settings
    And I close AOO

  Scenario: AOOTest-97 Table Shadow
    Given AOO is open
    When I create a new writer document
    And I insert a table and set table shadow including width, color, and location to bottom right
    And I repeat the shadow setting for 4 times with locations set to bottom left, top right, top left, and none
    And I save the document to odt format
    And I close and reopen the document
    Then the tables shadow settings should be the same as the original settings
    And I close AOO
