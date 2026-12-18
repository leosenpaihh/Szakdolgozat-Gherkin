# Csoport: 133
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-107_PureText-Character_Color.html
# Teszt: AOOTest-105_PureText-Bakground_color.html

Feature: Pure text formatting

  Background:
    Given AOO is opened

  Scenario: Set pure text character color
    When I create a new writer document
    Then the document is created successfully
    And I insert some text and set character color
    Then the character color is set successfully
    When I save to odt, close and reopen the document
    Then the character color is the same as after setting
    When I save to doc, close and reopen the document
    Then the character color is the same as after setting
    When I close AOO
    Then AOO is closed successfully

  Scenario: Set character background color
    When I create a new writer document
    Then the document is created successfully
    And I insert some text and set background color
    Then the background color is set successfully
    When I save to odt, close and reopen the document
    Then the text background color is the same as after setting
    When I save to doc, close and reopen the document
    Then the text background color is the same as after setting
    When I close AOO
    Then AOO is closed successfully
