# Csoport: 68
# Feltetel: hasonlo_utasitassal_r3
# AI: DEEPSEEK
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-176_PureText-Spacing.html
# Teszt: AOOTest-179_PureText-Underline.html

Feature: Pure text formatting

  Background:
    Given AOO is open

  Scenario: Set strikethrough for text
    When I create a new writer document
    Then the document is created successfully
    When I input some text and set strikethrough with line style BOLD
    Then strikethrough is set successfully
    When I repeat this for 6 times and set strikethrough with line styles DONTKNOW, DOUBLE, NONE, SINGLE, SLASH, X
    Then each setting is applied successfully
    When I save to odt, close and reopen to check the strikethrough setting
    Then it matches the setting from steps 2 and 3
    When I save to doc, close and reopen to check the strikethrough setting
    Then it matches the setting from steps 2 and 3
    When I close AOO
    Then AOO closes successfully

  Scenario: Set spacing between text
    When I create a new writer document
    Then the document is created successfully
    When I input some text and set spacing as condensed between text
    Then spacing is set successfully
    When I repeat this for 2 times and set spacing with expanded, normal
    Then each setting is applied successfully
    When I save to odt, close and reopen to check the spacing setting
    Then it matches the setting from steps 2 and 3
    When I save to doc, close and reopen to check the spacing setting
    Then it matches the setting from steps 2 and 3
    When I close AOO
    Then AOO closes successfully

  Scenario: Set underline and underline color for pure text
    When I create a new writer document
    Then the document is created successfully
    When I input some text and set underline with line style DOUBLE and line color
    Then underline is set successfully
    When I repeat this for 18 times and set line styles WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, DOUBLEWAVE
    Then each setting is applied successfully
    When I save to odt, close and reopen to check the underline setting
    Then it matches the setting from steps 2 and 3
    When I save to doc, close and reopen to check the underline setting
    Then it matches the setting from steps 2 and 3
    When I close AOO
    Then AOO closes successfully
