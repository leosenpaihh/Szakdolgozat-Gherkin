# Csoport: 9
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-175_PureText-Font_Size.html

Feature: Pure text formatting effects preservation

  Background:
    Given AOO is open

  Scenario Outline: Verify text formatting effect is preserved after saving and reopening
    When a new writer document is created
    And some text is inserted and <effect> effect is set
    And the document is saved to <format>, closed and reopened
    Then the text <effect> effect is the same as set
    And AOO is closed

    Examples:
      | effect   | format |
      | blink    | odt    |
      | blink    | doc    |
      | outline  | odt    |
      | outline  | doc    |
      | hidden   | odt    |
      | hidden   | doc    |
      | relief   | odt    |
      | relief   | doc    |
      | shadow   | odt    |
      | shadow   | doc    |
      | font size| odt    |
      | font size| doc    |

  Scenario: Verify emphasis effect is preserved after saving and reopening
    When a new text document is created
    And some text is inserted and emphasis effect is set as ACCENT_ABOVE
    And step 2 is repeated 8 times with emphasis effects ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE
    And the document is saved to odt, closed and reopened
    Then the emphasis effect is the same as set in steps 2 and 3
    When the document is saved to doc, closed and reopened
    Then the emphasis effect is the same as set in steps 2 and 3
    And AOO is closed

  Scenario: Verify pure text position is preserved after saving and reopening
    When a new writer document is created
    And some text is inserted and position is set as superscript
    And step 2 is repeated 2 times with position set as subscript and normal
    And the document is saved to odt, closed and reopened
    Then the pure text position is the same as set in steps 2 and 3
    When the document is saved to doc, closed and reopened
    Then the pure text position is the same as set in steps 2 and 3
    And AOO is closed
