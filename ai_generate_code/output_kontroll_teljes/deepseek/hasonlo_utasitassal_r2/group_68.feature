# Csoport: 68
# Feltetel: hasonlo_utasitassal_r2
# AI: DEEPSEEK
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-176_PureText-Spacing.html
# Teszt: AOOTest-179_PureText-Underline.html

Feature: Pure Text Formatting

  Background:
    Given AOO is open

  Scenario Outline: Test strikethrough formatting for pure text
    When I create a new writer document
    And I input some text and set strikethrough with line style <lineStyle>
    And I repeat the strikethrough setting for all line styles: BOLD, DONTKNOW, DOUBLE, NONE, SINGLE, SLASH, X
    And I save to <format>, close and reopen to check the strikethrough setting
    Then the strikethrough setting matches the original setting
    And I close AOO

    Examples:
      | lineStyle | format |
      | BOLD      | odt    |
      | BOLD      | doc    |

  Scenario Outline: Test spacing between text
    When I create a new writer document
    And I input some text and set spacing as <spacingType> between text
    And I repeat the spacing setting for all spacing types: condensed, expanded, normal
    And I save to <format>, close and reopen to check the spacing setting
    Then the spacing setting matches the original setting
    And I close AOO

    Examples:
      | spacingType | format |
      | condensed   | odt    |
      | condensed   | doc    |

  Scenario Outline: Test underline and underline color for pure text
    When I create a new writer document
    And I input some text and set underline with line style <lineStyle> and line color
    And I repeat the underline setting for all line styles: DOUBLE, WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, DOUBLEWAVE
    And I save to <format>, close and reopen to check the underline setting
    Then the underline setting matches the original setting
    And I close AOO

    Examples:
      | lineStyle | format |
      | DOUBLE    | odt    |
      | DOUBLE    | doc    |
