# Csoport: 133
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-107_PureText-Character_Color.html
# Teszt: AOOTest-105_PureText-Bakground_color.html

Feature: Pure text character formatting

  Background:
    Given AOO is open

  Scenario Outline: Set character <formatting> color and verify after save

    When I create a new Writer document
    Then the new document is created successfully
    When I insert some text and set <formatting> color
    Then the <formatting> color is set successfully
    When I save to <file_format>, close, and reopen to check the <formatting> color
    Then the <formatting> color matches the one set initially
    When I close AOO
    Then AOO closes successfully

    Examples:
      | formatting        | file_format |
      | character         | odt         |
      | character         | doc         |
      | background        | odt         |
      | background        | doc         |
