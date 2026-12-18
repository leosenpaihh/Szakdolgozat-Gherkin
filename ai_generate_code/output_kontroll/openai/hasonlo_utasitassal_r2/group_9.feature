# Csoport: 9
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-106_PureText-Blink.html
# Teszt: AOOTest-170_PureText-Outline_Effect.html
# Teszt: AOOTest-109_PureText-Emphasis.html
# Teszt: AOOTest-168_PureText-Hidden.html
# Teszt: AOOTest-171_PureText-Position.html
# Teszt: AOOTest-172_PureText-Relief_Effect.html
# Teszt: AOOTest-174_PureText-Shadow.html
# Teszt: AOOTest-175_PureText-Font_Size.html

Feature: Text Effects in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test text effects
    When <action>
    Then <result>
    And <check_odt>
    And <check_doc>
    And close AOO

  Examples:
    | action                                                        | result              | check_odt                                         | check_doc                                         |
    | new a writer document                                         | new successfully    | save to odt, close and reopen to check the effect | save to doc, close and reopen to check the effect |
    | insert some text and set blink effect for text               | setting successfully | same with step 2                                 | same with step 2                                 |
    | input some text and set outline effect                       | setting successfully | same with setting in step 2                       | same with setting in step 2                       |
    | insert some text and set emphasis effect as ACCENT_ABOVE     | setting successfully | same with setting in step 2&3                     | same with setting in step 2&3                     |
    | input some text and set hidden effect for the text           | setting successfully | same with setting in step 2                       | same with setting in step 2                       |
    | input some text and set position as superscript              | setting successfully | same with setting in step 2&3                     | same with setting in step 2&3                     |
    | input some text and set relief effect                         | setting successfully | same with setting in step 2                       | same with setting in step 2                       |
    | input some text and set shadow                                | setting successfully | same with setting in step 2                       | same with setting in step 2                       |
    | input some text and set font size for the text               | setting successfully | same with setting in step 2                       | same with setting in step 2                       |
