# Csoport: 68
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-176_PureText-Spacing.html
# Teszt: AOOTest-179_PureText-Underline.html

Feature: AOO Pure Text Formatting Persistence

  Background:
    Given AOO is open

  Scenario Outline: Test text formatting settings persistence
    Given I create a new writer document
    When I input text and set <setting_type> as "<style>"
    And I save to "odt" and reopen to check the "<setting_type>" setting
    And I save to "doc" and reopen to check the "<setting_type>" setting
    Then the settings should remain the same as the original input
    And I close AOO

    Examples:
      | setting_type  | style     |
      | strikethrough | BOLD      |
      | strikethrough | DONTKNOW  |
      | strikethrough | DOUBLE    |
      | strikethrough | NONE      |
      | strikethrough | SINGLE    |
      | strikethrough | SLASH     |
      | strikethrough | X         |
      | spacing       | condensed |
      | spacing       | expanded  |
      | spacing       | normal    |
      | underline     | DOUBLE    |
      | underline     | WAVE      |
      | underline     | SMALLWAVE |
      | underline     | SINGLE    |
      | underline     | NONE      |
      | underline     | LONGDASH  |
      | underline     | DOUBLEWAVE|
