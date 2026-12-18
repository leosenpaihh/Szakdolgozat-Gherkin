# Csoport: 133
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-107_PureText-Character_Color.html
# Teszt: AOOTest-105_PureText-Bakground_color.html

Feature: Character and Background Color Testing in AOO

  Background:
    Given Open AOO

  Scenario Outline: Test character and background color functionality
    When <action>
    Then <result>

  Examples:
    | action                                                | result                     |
    | new a writer document                                 | new successfully           |
    | insert some text and set character color             | setting successfully        |
    | save to odt, close and reopen to check the character color | same with step 2         |
    | save to doc, close and reopen to check the character color   | same with step 2         |
    | close AOO                                           | close successfully         |

    | action                                                | result                     |
    | new a writer document                                 | new successfully           |
    | insert some text and set background color            | setting successfully        |
    | save to odt, close and reopen to check the text background color | same with step 2         |
    | save to doc, close and reopen to check the text background color   | same with step 2         |
    | close AOO                                           | close successfully         |
