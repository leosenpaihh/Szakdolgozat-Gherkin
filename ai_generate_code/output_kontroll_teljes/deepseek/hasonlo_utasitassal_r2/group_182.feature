# Csoport: 182
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-166_PureText-Locale.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: PureText Locale and Hyperlink

  Background:
    Given AOO is open

  Scenario: Test default locale
    When I create a new writer document
    Then the document is created successfully
    When I save to odt, close and reopen to check the locale
    Then it is the same with default setting
    When I save to doc, close and reopen to check the locale
    Then it is the same with default setting
    When I close AOO
    Then AOO closes successfully

  Scenario: Test set text as object hyperlink
    When I create a new writer document
    Then the document is created successfully
    When I save to odt, close and reopen to check the hyperlink
    Then the default language is en
    When I save to doc, close and reopen to check the hyperlink
    Then the default language is en
    When I close AOO
    Then AOO closes successfully
