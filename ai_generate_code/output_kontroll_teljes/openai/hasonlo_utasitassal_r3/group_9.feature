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

Feature: Text Effects in AOO

  Background: 
    Given Open AOO

  Scenario Outline: Test text effects
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set <effect> effect
    Then the effect should be set successfully
    When I save to odt, close and reopen to check the <effect> effect
    Then the effect should still be visible
    When I save to doc, close and reopen to check the <effect> effect
    Then the effect should still be visible
    And I close AOO

  Examples: 
    | effect                         |
    | blink                         |
    | outline                       |
    | emphasis                      |
    | hidden                        |
    | position                      |
    | relief                        |
    | shadow                        |
    | font size                     |
