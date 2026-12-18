# Csoport: 182
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-166_PureText-Locale.html
# Teszt: AOOTest-169_PureText-Hyperlink.html

Feature: Pure Text Locale and Hyperlink Tests

  Scenario: Test default locale in PureText document
    Given AOO is open
    When I create a new writer document
    Then the document is created successfully
    When I save to odt, close and reopen to check the locale
    Then it is the same with default setting
    When I save to doc, close and reopen to check the locale
    Then it is the same with default setting
    When I close AOO
    Then AOO closes successfully

  Scenario: Test setting text as object hyperlink
    Given AOO is open
    When I create a new writer document
    Then the document is created successfully
    When I save to odt, close and reopen to check the pure text hyperlink
    Then the default language is en
    When I save to doc, close and reopen to check the pure text hyperlink
    Then the default language is en
    When I close AOO
    Then AOO closes successfully
