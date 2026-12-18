# Csoport: 182
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-166_PureText-Locale.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: AOO Document Testing

  Background:
    Given open AOO

  Scenario Outline: Test document functionalities
    When <action>
    Then <result>

  Examples:
    | action                                          | result                                   |
    | new a writer document                          | new successfully                        |
    | save to odt, close and reopen to check the locale | same with default setting              |
    | save to doc, close and reopen to check the locale | same with default setting              |
    | close AOO                                     | close successfully                      |

  Scenario Outline: Test hyperlink functionalities
    When <action>
    Then <result>

  Examples:
    | action                                          | result                                   |
    | new a writer document                          | new successfully                        |
    | save to odt, close and reopen to check the pure text hyperlink | default language:en                  |
    | save to doc, close and reopen to check the pure text hyperlink | default language:en                  |
    | close AOO                                     |                                          |
