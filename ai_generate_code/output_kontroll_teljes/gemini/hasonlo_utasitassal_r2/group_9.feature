# Csoport: 9
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-175_PureText-Font_Size.html

Feature: Text Formatting Persistence in AOO Writer

Background:
  Given AOO is open

Scenario Outline: Verify text formatting persistence after saving and reopening
  Given a new writer document
  When I input some text and set the <effect>
  And I save the document as "odt", close it, and reopen it to check the <effect>
  And I save the document as "doc", close it, and reopen it to check the <effect>
  Then I close AOO

  Examples:
    | effect           |
    | blink effect     |
    | outline effect   |
    | hidden effect    |
    | relief effect    |
    | shadow           |
    | font size        |

Scenario: Verify text position settings persistence
  Given a new writer document
  When I input some text and set position as superscript
  And I repeat the setting for subscript and normal
  And I save the document as "odt", close it, and reopen it to check the text position
  And I save the document as "doc", close it, and reopen it to check the text position
  Then I close AOO

Scenario: Verify text emphasis effects persistence
  Given a new text document
  When I insert some text and set emphasis effect as ACCENT_ABOVE
  And I set emphasis effect as ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, and DISK_ABOVE
  And I save the document as "odt", close it, and reopen it to check the emphasis effect
  And I save the document as "doc", close it, and reopen it to check the emphasis effect
  Then I close AOO
