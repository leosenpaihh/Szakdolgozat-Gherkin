# Cluster: 68
# AI: DEEPSEEK
# Tesztesetek száma: 3

Feature: Pure Text Formatting

  Background:
    Given AOO is open

  Scenario Outline: Set strikethrough for text and verify persistence
    Given a new writer document is created successfully
    When I input some text and set strikethrough with line style <style>
    And I repeat the strikethrough setting for 6 times with line styles DONTKNOW, DOUBLE, NONE, SINGLE, SLASH, X
    And I save to <format>, close and reopen to check the strikethrough setting
    Then the strikethrough setting is the same as the original setting
    And I close AOO successfully

    Examples:
      | style | format |
      | BOLD  | odt    |
      | BOLD  | doc    |

  Scenario Outline: Set spacing between text and verify persistence
    Given a new writer document is created successfully
    When I input some text and set spacing as condensed between text
    And I repeat the spacing setting for 2 times with expanded and normal
    And I save to <format>, close and reopen to check the spacing setting
    Then the spacing setting is the same as the original setting
    And I close AOO successfully

    Examples:
      | format |
      | odt    |
      | doc    |

  Scenario Outline: Set underline and underline color for pure text and verify persistence
    Given a new writer document is created successfully
    When I input some text and set underline with line style DOUBLE and line color
    And I repeat the underline setting for 18 times with line styles WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, DOUBLEWAVE
    And I save to <format>, close and reopen to check the underline setting
    Then the underline setting is the same as the original setting
    And I close AOO successfully

    Examples:
      | format |
      | odt    |
      | doc    |