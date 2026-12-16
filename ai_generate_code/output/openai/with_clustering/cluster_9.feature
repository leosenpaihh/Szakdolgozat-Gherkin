# Cluster: 9
# AI: OPENAI
# Tesztesetek száma: 8

Feature: Pure Text Effects Testing

  Background: 
    Given Open AOO

  Scenario Outline: Test pure text effect
    When a new writer document is created
    Then the document should be new successfully
    And input some text and set <effect> effect
    Then the setting should be successfully 
    And save to odt, close and reopen to check the <effect> effect
    And save to doc, close and reopen to check the <effect> effect
    And close AOO

  Examples:
    | effect                    |
    | blink                    |
    | outline                  |
    | emphasis                  |
    | hidden                    |
    | position                  |
    | relief                    |
    | shadow                   |
    | font size                |