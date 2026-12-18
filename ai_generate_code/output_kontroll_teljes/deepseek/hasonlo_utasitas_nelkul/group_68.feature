# Csoport: 68
# Feltetel: hasonlo_utasitas_nelkul
# AI: DEEPSEEK
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-176_PureText-Spacing.html
# Teszt: AOOTest-179_PureText-Underline.html

Feature: Text formatting in AOO Writer

  Scenario: AOOTest-177 PureText-StrikeThrough
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text, and set strikethrough with line style_BOLD
    Then setting successfully
    When repeat step 2 for 6 times, and set strikethrough with line style_DONTKNOW,DOUBLE,NONE,SINGLE,SLASH,X
    Then setting successfully
    When save to odt, close and reopen to check the strikethrough setting
    Then same with setting in step 2&3
    When save to doc, close and reopen to check the strikethrough setting
    Then same with setting in step 2&3
    When close AOO
    Then close successfully

  Scenario: AOOTest-176 PureText-Spacing
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text, and set spacing as condensed between text
    Then setting successfully
    When repeat step 2 for 2 times, and set spacing with expanded,normal
    Then setting successfully
    When save to odt, close and reopen to check the spacing setting
    Then same with setting in step 2 &3
    When save to doc, close and reopen to check the spacing setting
    Then same with setting in step 2 & 3
    When close AOO
    Then close successfully

  Scenario: AOOTest-179 PureText-Underline
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text, and set underline with the line style_DOUBLE, and line color
    Then setting successfully
    When repeat step 2 for 18 times, and set line style WAVE,SMALLWAVE,SINGLE,NONE,LONGDASH,DOUBLEWAVE
    Then setting successfully
    When save to odt, close and reopen to check the underline setting
    Then same with setting in step 2&3
    When save to doc, close and reopen to check the underline setting
    Then same with setting in step 2&3
    When close AOO
    Then close successfully
