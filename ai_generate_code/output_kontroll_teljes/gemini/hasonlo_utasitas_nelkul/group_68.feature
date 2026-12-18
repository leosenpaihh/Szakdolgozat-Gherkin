# Csoport: 68
# Feltetel: hasonlo_utasitas_nelkul
# AI: GEMINI
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-176_PureText-Spacing.html
# Teszt: AOOTest-179_PureText-Underline.html

Feature: Text Formatting in AOO Writer

Background:
Given AOO is open

Scenario: AOOTest-177_PureText-StrikeThrough
Given I have a new writer document
When I input some text and set strikethrough with line style BOLD
And I repeat the setting for 6 times with line style DONTKNOW, DOUBLE, NONE, SINGLE, SLASH, X
And I save to odt, close and reopen to check the strikethrough setting
Then the settings match the original
And I save to doc, close and reopen to check the strikethrough setting
Then the settings match the original
And I close AOO

Scenario: AOOTest-176_PureText-Spacing
Given I have a new writer document
When I input some text and set spacing as condensed between text
And I repeat the setting for 2 times with spacing expanded, normal
And I save to odt, close and reopen to check the spacing setting
Then the settings match the original
And I save to doc, close and reopen to check the spacing setting
Then the settings match the original
And I close AOO

Scenario: AOOTest-179_PureText-Underline
Given I have a new writer document
When I input some text and set underline with the line style DOUBLE and line color
And I repeat the setting for 18 times with line style WAVE, SMALLWAVE, SINGLE, NONE, LONGDASH, DOUBLEWAVE
And I save to odt, close and reopen to check the underline setting
Then the settings match the original
And I save to doc, close and reopen to check the underline setting
Then the settings match the original
And I close AOO
