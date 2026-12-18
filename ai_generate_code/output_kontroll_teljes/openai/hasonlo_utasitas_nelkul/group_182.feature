# Csoport: 182
# Feltetel: hasonlo_utasitas_nelkul
# AI: OPENAI
# Teszt: AOOTest-166_PureText-Locale.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: AOO Test Cases

  Background:
    Given open AOO

  Scenario: Test default locale
    When new a writer document
    Then new successfully
    When save to odt
    Then close and reopen to check the locale
    And same with default setting
    When save to doc
    Then close and reopen to check the locale
    And same with default setting
    When close AOO
    Then close successfully

  Scenario: Test set text as object hyperlink
    When new a writer document
    Then new successfully
    When save to odt
    Then close and reopen to check the pure text hyperlink
    And default language:en
    When save to doc
    Then close and reopen to check the pure text hyperlink
    And default language:en
    When close AOO
    Then
