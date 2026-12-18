# Csoport: 9
# Feltetel: hasonlo_utasitassal_r3
# AI: GEMINI
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-175_PureText-Font_Size.html

Feature: AOO Pure Text Formatting

  Background:
    Given I open AOO

  Scenario Outline: Verify text formatting persistence in documents
    Given I create a new writer document
    When I input some text and set the <effect>
    And I save to "odt", close and reopen to check the "effect"
    And I save to "doc", close and reopen to check the "effect"
    Then I close AOO

    Examples:
      | effect |
      | blink effect |
      | outline effect |
      | hidden effect |
      | relief effect |
      | shadow |
      | font size |

  Scenario: Verify emphasis effect persistence
    Given I create a new text document
    When I set emphasis effect as "ACCENT_ABOVE"
    And I set emphasis effect as "ACCENT_BELOW", "CIRCLE_ABOVE", "CIRCLE_BELOW", "DISK_ABOVE"
    And I save to "odt", close and reopen to check the emphasis effect
    And I save to "doc", close and reopen to check the emphasis effect
    Then I close AOO

  Scenario: Verify text position persistence
    Given I create a new writer document
    When I set position as "superscript"
    And I set position as "subscript"
    And I set position as "normal"
    And I save to "odt", close and reopen to check the text position
    And I save to "doc", close and reopen to check the text position
    Then I close AOO
