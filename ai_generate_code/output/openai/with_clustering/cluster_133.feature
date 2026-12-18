# Cluster: 133
# AI: OPENAI
# Tesztesetek száma: 2

Feature: Text Character and Background Color Testing

  Background:
    Given Open AOO

  Scenario Outline: Test character and background color settings
    When I "<action>" in the document
    Then the action "<result>"

    Examples:
      | action                                                      | result                    |
      | new a writer document                                       | new successfully          |
      | insert some text and set character color                   | setting successfully       |
      | save to odt, close and reopen to check the character color | same with step 2         |
      | save to doc, close and reopen to check the character color  | same with step 2         |
      | close AOO                                                 | close successfully         |

  Scenario Outline: Test background color settings
    When I "<action>" in the document
    Then the action "<result>"

    Examples:
      | action                                                      | result                    |
      | new a writer document                                       | new successfully          |
      | insert some text and set background color                  | setting successfully       |
      | save to odt, close and reopen to check the text background color | same with step 2         |
      | save to doc, close and reopen to check the text background color   | same with step 2         |
      | close AOO                                                 | close successfully         |