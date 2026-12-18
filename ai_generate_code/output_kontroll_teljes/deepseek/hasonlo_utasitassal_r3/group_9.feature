# Csoport: 9
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-175_PureText-Font_Size.html

Feature: Pure text formatting effects in Writer documents

  Background:
    Given AOO is open

  Scenario Outline: Verify text formatting effect persists after save and reopen
    When creating a new writer document
    And inserting some text and setting <effect> effect for the text
    And saving to <format>, closing and reopening to check the <effect> effect
    And verifying the effect is <expected>
    And closing AOO
    Then the <effect> effect is preserved in <format>

    Examples:
      | effect        | format | expected                    |
      | blink         | odt    | same as original setting    |
      | blink         | doc    | same as original setting    |
      | outline       | odt    | same as original setting    |
      | outline       | doc    | same as original setting    |
      | emphasis      | odt    | same as original setting    |
      | emphasis      | doc    | same as original setting    |
      | hidden        | odt    | same as original setting    |
      | hidden        | doc    | same as original setting    |
      | position      | odt    | same as original setting    |
      | position      | doc    | same as original setting    |
      | relief        | odt    | same as original setting    |
      | relief        | doc    | same as original setting    |
      | shadow        | odt    | same as original setting    |
      | shadow        | doc    | same as original setting    |
      | font size     | odt    | same as original setting    |
      | font size     | doc    | same as original setting    |

  Scenario: Verify multiple emphasis effects persist after save and reopen
    When creating a new text document
    And inserting some text and setting emphasis effect as ACCENT_ABOVE
    And repeating the emphasis setting for ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE
    And saving to odt, closing and reopening to check the emphasis effect
    And verifying the emphasis effects match the original settings
    And saving to doc, closing and reopening to check the emphasis effect
    And verifying the emphasis effects match the original settings
    And closing AOO
    Then all emphasis effects are preserved in both odt and doc formats

  Scenario: Verify multiple position effects persist after save and reopen
    When creating a new writer document
    And inserting some text and setting position as superscript
    And repeating the position setting for subscript and normal
    And saving to odt, closing and reopening to check the text position
    And verifying the position settings match the original settings
    And saving to doc, closing and reopening to check the text position
    And verifying the position settings match the original settings
    And closing AOO
    Then all position settings are preserved in both odt and doc formats
