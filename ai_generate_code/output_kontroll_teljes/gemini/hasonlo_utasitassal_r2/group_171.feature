# Csoport: 171
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-93_Table-Background_color.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-95_Table-Border.html

Feature: Table formatting persistence in AOO

  Background:
    Given I open AOO

  Scenario Outline: Verify table property persistence after saving and reopening
    Given I create a new writer document
    And I insert a table
    When I set the table "<property>"
    And I save the document as odt
    And I close and reopen the document
    Then the table "<property>" should remain unchanged
    And I close AOO

    Examples:
      | property            |
      | background color    |
      | row height          |
      | border configuration|
