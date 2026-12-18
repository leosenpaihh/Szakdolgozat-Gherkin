# Csoport: 171
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-93_Table-Background_color.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-95_Table-Border.html

Feature: Table formatting persistence in ODT documents

  Background:
    Given AOO is open

  Scenario Outline: Verify table formatting setting persists after saving to ODT, closing and reopening
    Given a new writer document is created successfully
    When I insert a table and set <formatting>
    And I save to odt, close and reopen the document
    Then the <formatting> is the same as before saving
    And I close AOO successfully

    Examples:
      | formatting                                                                      |
      | the table background color                                                      |
      | the table first row height with autoheight unchecked                            |
      | the table border top, bottom, left, right, horizontal, vertical lines with line color and line style |
