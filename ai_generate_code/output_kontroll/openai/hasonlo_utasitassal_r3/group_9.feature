# Csoport: 9
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-175_PureText-Font_Size.html

Feature: Pure Text Effects in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test pure text effect
    When <action>
    Then <result>
    And <check_odt>
    And <check_doc>
    And Close AOO

  Examples:
    | action                                                             | result               | check_odt                                                  | check_doc                                                  |
    | new a writer document                                              | new successfully     | save to odt, close and reopen to check the blink effect   | save to doc, close and reopen to check the blink effect   |
    | input some text and set blink effect for text                     | setting successfully  | save to odt, close and reopen to check the outline effect  | save to doc, close and reopen to check the outline effect  |
    | new a text document                                                | new successfully     | save to odt, close and reopen to check the emphasis effect  | save to doc, close and reopen to check the emphasis effect  |
    | input some text, and set hidden effect for the text               | setting successfully  | save to odt, close and reopen to check the hidden effect    | save to doc, close and reopen to check the hidden effect    |
    | input some text, and set position as superscript                  | setting successfully  | save to odt, close and reopen to check the pure text position| save to doc, close and reopen to check the pure text position|
    | input some text, and set relief effect                             | setting successfully  | save to odt, close and reopen to check the pure text relief effect | save to doc, close and reopen to check the pure text relief effect |
    | input some text, and set shadow                                    | setting successfully  | save to odt, close and reopen to check the shadow setting   | save to doc, close and reopen to check the shadow setting   |
    | input some text, and set font size for the text                   | setting successfully  | save to odt, close and reopen to check the font size       | save to doc, close and reopen to check the font size       |
