# Cluster: 133
# AI: DEEPSEEK
# Tesztesetek száma: 2

Feature: Pure text formatting persistence in Writer

  Background:
    Given AOO is open

  Scenario Outline: Set pure text character color and verify after save, close, and reopen
    When I create a new writer document
    Then the new document is created successfully
    When I insert some text and set character color to <color>
    Then the character color is set successfully
    When I save to <format>, close, and reopen to check the character color
    Then the character color is the same as after setting
    When I close AOO
    Then AOO closes successfully

    Examples:
      | color | format |
      | red   | odt    |
      | red   | doc    |

  Scenario Outline: Set pure text background color and verify after save, close, and reopen
    When I create a new writer document
    Then the new document is created successfully
    When I insert some text and set background color to <color>
    Then the background color is set successfully
    When I save to <format>, close, and reopen to check the text background color
    Then the text background color is the same as after setting
    When I close AOO
    Then AOO closes successfully

    Examples:
      | color | format |
      | yellow| odt    |
      | yellow| doc    |