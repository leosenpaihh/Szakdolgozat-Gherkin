# Cluster: 68
# AI: OPENAI
# Tesztesetek száma: 3

Feature: Text Formatting Tests

  Background:
    Given open AOO

  Scenario Outline: Test text formatting features
    Given new a writer document
    And input some text and set <format_type> with <style>
    And repeat step 2 for <repeat_count> times and set <additional_styles>
    Then save to odt
    And close and reopen to check the <format_type> setting
    Then save to doc
    And close and reopen to check the <format_type> setting
    And close AOO

  Examples:
    | format_type | style         | repeat_count | additional_styles                                  |
    | strikethrough| line style_BOLD | 6            | line style_DONTKNOW,DOUBLE,NONE,SINGLE,SLASH,X    |
    | spacing      | condensed     | 2            | expanded,normal                                    |
    | underline    | line style_DOUBLE | 18          | line style WAVE,SMALLWAVE,SINGLE,NONE,LONGDASH,DOUBLEWAVE |