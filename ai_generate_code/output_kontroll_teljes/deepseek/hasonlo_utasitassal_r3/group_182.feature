# Csoport: 182
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-166_PureText-Locale.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: PureText Locale and Hyperlink Tests

  Scenario Outline: Verify locale settings for pure text documents
    Given AOO is open
    And a new writer document is created successfully
    When the document is saved to <format>, closed, and reopened to check the locale
    Then the locale is same with default setting
    When AOO is closed
    Then AOO closes successfully

    Examples:
      | format |
      | odt    |
      | doc    |

  Scenario Outline: Verify pure text hyperlink persistence
    Given AOO is open
    And a new writer document is created successfully
    When text is set as an object hyperlink
    And the document is saved to <format>, closed, and reopened to check the pure text hyperlink
    Then the default language is en
    When AOO is closed
    Then AOO is closed

    Examples:
      | format |
      | odt    |
      | doc    |
