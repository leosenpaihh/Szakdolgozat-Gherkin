# Csoport: 182
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-166_PureText-Locale.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: AOO Test Cases

  Background:
    Given open AOO

  Scenario Outline: Test default locale
    When <action>
    Then <result>

    Examples:
      | action                                               | result                     |
      | new a writer document                               | new successfully           |
      | save to odt, close and reopen to check the locale  | same with default setting   |
      | save to doc, close and reopen to check the locale   | same with default setting   |
      | close AOO                                          | close successfully          |

  Scenario Outline: Test set text as object hyperlink
    When <action>
    Then <result>

    Examples:
      | action                                               | result                     |
      | new a writer document                               | new successfully           |
      | save to odt, close and reopen to check the hyperlink | default language:en        |
      | save to doc, close and reopen to check the hyperlink  | default language:en        |
      | close AOO                                          |                           |
