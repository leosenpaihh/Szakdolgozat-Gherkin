# Csoport: 133
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-107_PureText-Character_Color.html
# Teszt: AOOTest-105_PureText-Bakground_color.html

Feature: Text Character Color and Background Color Testing

  Background:
    Given Open AOO

  Scenario: Test character color functionality
    When I create a new writer document
    Then the document should be created successfully
    When I insert some text and set the character color
    Then the character color should be set successfully
    When I save to odt
    And I close and reopen to check the character color
    Then the character color should match the expected value
    When I save to doc
    And I close and reopen to check the character color
    Then the character color should match the expected value
    When I close AOO
    Then AOO should close successfully

  Scenario: Test background color functionality
    When I create a new writer document
    Then the document should be created successfully
    When I insert some text and set the background color
    Then the background color should be set successfully
    When I save to odt
    And I close and reopen to check the text background color
    Then the background color should match the expected value
    When I save to doc
    And I close and reopen to check the text background color
    Then the background color should match the expected value
    When I close AOO
    Then AOO should close successfully
