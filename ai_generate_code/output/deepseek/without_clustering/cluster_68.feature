# Cluster: 68
# AI: DEEPSEEK
# Tesztesetek száma: 3

# Source: AOOTest-177_PureText-StrikeThrough.html
Feature: Strikethrough text formatting

Scenario: Test strikethrough settings for pure text
Given open AOO
When new a writer document
Then new successfully
When input some text,and set strikethrough with line style_BOLD
Then setting successfully
When repeat step 2 for 6 times,and set strikethrough with line style_DONTKNOW,DOUBLE,NONE,SINGLE,SLASH,X
Then setting successfully
When save to odt,close and reopen to check the strikethrough setting
Then same with setting in step 2&3
When save to doc,close and reopen to check the strikethrough setting
Then same with setting in step 2&3
When close AOO
Then close successfully

# Source: AOOTest-176_PureText-Spacing.html
Feature: AOOTest-176 PureText Spacing

  Scenario: Test spacing between text in Writer documents
    Given AOO is open
    When a new writer document is created
    Then the new writer document is created successfully
    When some text is input and spacing is set as condensed between text
    Then the spacing setting is applied successfully
    When step 2 is repeated for 2 times and spacing is set with expanded, normal
    Then the spacing setting is applied successfully
    When the document is saved to odt, closed and reopened to check the spacing setting
    Then the spacing is the same with setting in step 2 and 3
    When the document is saved to doc, closed and reopened to check the spacing setting
    Then the spacing is the same with setting in step 2 and 3
    When AOO is closed
    Then AOO is closed successfully

# Source: AOOTest-179_PureText-Underline.html
Feature: Test set underline and underline color for pure text

  Scenario: Verify underline settings are preserved after saving and reopening in ODT and DOC formats
    Given open AOO
    When new a writer document
    Then new successfully
    When input some text,and set underline with the line style_DOUBLE,and line color
    Then setting successfully
    When repeat step 2 for 18 times,and set line style WAVE,SMALLWAVE,SINGLE,NONE,LONGDASH,DOUBLEWAVE,
    Then setting successfully
    When save to odt,close and reopen to check the underline setting
    Then same with setting in step 2&3
    When save to doc,close and reopen to check the underline setting
    Then same with setting in step 2&3
    When close AOO
    Then close successfully

