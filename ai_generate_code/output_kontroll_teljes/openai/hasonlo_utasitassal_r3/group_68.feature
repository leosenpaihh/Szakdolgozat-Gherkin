# Csoport: 68
# Feltetel: hasonlo_utasitassal_r3
# AI: OPENAI
# Teszt: AOOTest-177_PureText-StrikeThrough.html
# Teszt: AOOTest-176_PureText-Spacing.html
# Teszt: AOOTest-179_PureText-Underline.html

Feature: Text Formatting in AOO

  Background: 
    Given I have opened AOO

  Scenario Outline: Setting text formatting
    When I create a new writer document
    Then the document should be created successfully
    When I input some text and set <format_type> with <style>
    Then the setting should be applied successfully
    When I repeat the previous step <repeat_count> times and set <additional_styles>
    Then the setting should be applied successfully
    When I save the document as <file_type>& close and reopen it
    Then the formatting setting should remain the same
    When I save the document as <doc_type>& close and reopen it
    Then the formatting setting should remain the same
    When I close AOO
    Then AOO should close successfully

  Examples:
    | format_type  | style           | repeat_count | additional_styles                                    | file_type | doc_type  |
    | strikethrough| line style_BOLD | 6            | line style_DONTKNOW,DOUBLE,NONE,SINGLE,SLASH,X     | odt       | doc       |
    | spacing      | condensed       | 2            | expanded,normal                                      | odt       | doc       |
    | underline     | line style_DOUBLE| 18           | WAVE,SMALLWAVE,SINGLE,NONE,LONGDASH,DOUBLEWAVE     | odt       | doc       |
