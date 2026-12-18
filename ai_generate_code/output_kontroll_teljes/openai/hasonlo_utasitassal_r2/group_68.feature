# Csoport: 68
# Feltetel: hasonlo_utasitassal_r2
# AI: OPENAI
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-176_PureText-Spacing.html
# Teszt: AOOTest-179_PureText-Underline.html

Feature: Text Formatting in AOO

  Background:
    Given I open AOO

  Scenario Outline: Test text formatting settings
    When I create a new writer document
    Then the document is created successfully
    When I input some text and set <formatting> 
    Then the setting is applied successfully
    When I repeat the previous step for <repeats> times and set <formatting_variations> 
    Then the setting is applied successfully
    When I save to <file_type> and close, then reopen to check the <check_setting>
    Then the setting is the same as in previous steps
    When I save to <file_type> and close, then reopen to check the <check_setting>
    Then the setting is the same as in previous steps
    When I close AOO
    Then I close successfully

  Examples:
    | formatting                                      | repeats | formatting_variations                                  | file_type | check_setting       |
    | strikethrough with line style_BOLD            | 6       | strikethrough with line style_DONTKNOW,DOUBLE,NONE,SINGLE,SLASH,X | odt       | strikethrough setting |
    | spacing as condensed between text               | 2       | expanded,normal                                       | odt       | spacing setting       |
    | underline with line style_DOUBLE and line color | 18      | WAVE,SMALLWAVE,SINGLE,NONE,LONGDASH,DOUBLEWAVE      | odt       | underline setting      |
