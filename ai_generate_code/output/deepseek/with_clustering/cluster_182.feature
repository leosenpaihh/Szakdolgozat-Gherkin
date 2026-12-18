# Cluster: 182
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Pure Text Locale and Hyperlink Tests

  Background:
    Given AOO is opened

  Scenario: Test default locale and saving in different formats
    When a new writer document is created successfully
    Then the default locale is set
    When the document is saved to odt, closed, and reopened to check the locale
    Then the locale is the same with default setting
    When the document is saved to doc, closed, and reopened to check the locale
    Then the locale is the same with default setting
    When AOO is closed
    Then AOO is closed successfully

  Scenario: Test setting text as object hyperlink and saving in different formats
    When a new writer document is created successfully
    Then the text is set as object hyperlink
    When the document is saved to odt, closed, and reopened to check the pure text hyperlink
    Then the default language is en
    When the document is saved to doc, closed, and reopened to check the pure text hyperlink
    Then the default language is en
    When AOO is closed
    Then AOO is closed successfully