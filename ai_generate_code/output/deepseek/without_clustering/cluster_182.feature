# Cluster: 182
# AI: DEEPSEEK
# Tesztesetek száma: 2

# Source: AOOTest-166_PureText-Locale.html
Feature: Locale settings in Writer documents

Scenario: Test default locale and verify after saving and reopening in ODT and DOC formats
  Given open AOO
  When new a writer document
  Then new successfully
  When save to odt, close and reopen to check the locale
  Then same with default setting
  When save to doc, close and reopen to check the locale
  Then same with default setting
  When close AOO
  Then close successfully

# Source: AOOTest-169_PureText-Hyperlink.html
Feature: Pure text hyperlink test

  Scenario: Test pure text hyperlink in Writer document
    Given open AOO
    When new a writer document
    Then new successfully
    When test set text as object hyperlink
    And save to odt,close and reopen to check the pure text hyperlink
    Then save to odt,close and reopen to check the locale:
    And default launge:en
    When save to doc,close and reopen to check the pure text hyperlink
    Then save to doc,close and reopen to check the locale:
    And default language:en
    When close AOO
    Then close successfully

