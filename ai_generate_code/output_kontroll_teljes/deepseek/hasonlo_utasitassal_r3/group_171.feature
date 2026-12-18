# Csoport: 171
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-93_Table-Background_color.html
# Teszt: AOOTest-92_Table-Row_Height.html
# Teszt: AOOTest-95_Table-Border.html

Feature: Table formatting persistence in Writer documents

  Background:
    Given AOO is opened

  Scenario Outline: Verify table <property> setting persists after saving to ODT, closing and reopening
    When a new writer document is created
    And a table is inserted
    And the table <property> is set to <value>
    And the document is saved to ODT, closed and reopened
    Then the table <property> should match the setting from before saving
    And AOO is closed successfully

    Examples:
      | property        | value                                                                    |
      | background color| a background color                                                       |
      | first row height| a specific height with autoheight unchecked                              |
      | border          | topline, bottomline, leftline, rightline, horizontalline, verticalline with line color and line style |
