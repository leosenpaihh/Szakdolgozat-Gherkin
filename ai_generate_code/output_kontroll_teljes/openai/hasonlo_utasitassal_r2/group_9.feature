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

Feature: Pure Text Effects in AOO

  Background: 
    Given Open AOO

  Scenario Outline: Test setting pure text effects
    When <action>
    Then <result>
  
  Examples: 
    | action                                                             | result                       |
    | new a writer document                                             | new successfully             |
    | insert some text and set blink effect for text                   | setting successfully          |
    | save to odt, close and reopen to check the text blink effect     | same with step 2            |
    | save to doc, close and reopen to check text blink effect         | same with step 2            |
    | close AOO                                                        | close successfully            |

    | action                                                             | result                       |
    | new a writer document                                             | new successfully             |
    | input some text and set outline effect                           | setting successfully          |
    | save to odt, close and reopen to check the text outline effect   | same with setting in step 2  |
    | save to doc, close and reopen to check the text outline effect    | same with setting in step 2  |
    | close AOO                                                        | close successfully            |

    | action                                                             | result                       |
    | new a text document                                              | new successfully             |
    | insert some text and set emphasis effect as ACCENT_ABOVE        | setting successfully          |
    | repeat step 2 for 8 times, and set emphasis effect as ACCENT_BELOW, CIRCLE_ABOVE, CIRCLE_BELOW, DISK_ABOVE | setting successfully          |
    | save to odt, close and reopen to check the emphasis effect      | same with setting in step 2&3|
    | save to doc, close and reopen to check the emphasis effect      | same with setting in step 2&3|
    | close AOO                                                        |                            |

    | action                                                             | result                       |
    | new a writer document                                             | new successfully             |
    | input some text and set hidden effect for the text              | setting successfully          |
    | save to odt, close and reopen to check the hidden effect        | same with setting in step 2  |
    | save to doc, close and reopen to check the hidden effect        | same with setting in step 2  |
    | close AOO                                                        | close successfully            |

    | action                                                             | result                       |
    | new a writer document                                             | new successfully             |
    | input some text and set position as superscript                 | setting successfully          |
    | repeat step 2 for 2 times, and set pure text position as subscript, normal | setting successfully          |
    | save to odt, close and reopen to check the pure text position   | same with setting in step 2&3|
    | save to doc, close and reopen to check the pure text position    | same with setting in step 2&3|
    | close AOO                                                        | close successfully            |

    | action                                                             | result                       |
    | new a writer document                                             | new successfully             |
    | input some text and set relief effect                            | setting successfully          |
    | save to odt, close and reopen to check the pure text relief effect | same with setting in step 2  |
    | save to doc, close and reopen to check the pure text relief effect  | same with setting in step 2  |
    | close AOO                                                        | close successfully            |

    | action                                                             | result                       |
    | new a writer document                                             | new successfully             |
    | input some text and set shadow                                   | setting successfully          |
    | save to odt, close and reopen to check the shadow setting        | same with setting in step 2  |
    | save to doc, close and reopen to check the shadow setting        | same with setting in step 2  |
    | close AOO                                                        | close successfully            |

    | action                                                             | result                       |
    | new a writer document                                             | new successfully             |
    | input some text and set font size for the text                  | setting successfully          |
    | save to odt, close and reopen to check the font size            | same with setting in step 2  |
    | save to doc, close and reopen to check the font size            | same with setting in step 2  |
    | close AOO                                                        | close successfully            |
