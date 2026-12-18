# Cluster: 182
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-166_PureText-Locale.html
Feature: PureText Locale Testing

  Background:
    Given open AOO

  Scenario Outline: Verify default locale retention after file format conversion
    Given new a writer document
    When <action>
    Then the locale should be <result>
    And close AOO

    Examples:
      | action                                             | result                     |
      | save to odt,close and reopen to check the locale   | same with default setting |
      | save to doc,close and reopen to check the locale   | same with default setting |

# Source: AOOTest-169_PureText-Hyperlink.html
Feature: AOOTest-169 PureText Hyperlink

  Background:
    Given open AOO

  Scenario: Test set text as object hyperlink and save to ODT and DOC
    Given new a writer document
    Then new successfully
    When test set text as object hyperlink
    And save to odt,close and reopen to check the pure text hyperlink
    Then save to odt,close and reopen to check the locale: default launge:en
    When save to doc,close and reopen to check the pure text hyperlink
    Then save to doc,close and reopen to check the locale: default language:en
    And close AOO

