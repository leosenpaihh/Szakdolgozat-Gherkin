# Cluster: 68
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 68

# Source: AOOTest-177_PureText-StrikeThrough.html
    Scenario: AOOTest-177 PureText-StrikeThrough
        Given new a writer document
        When input some text,and set strikethrough with line style_BOLD
        When repeat step 2 for 6 times,and set strikethrough with line style_DONTKNOW,DOUBLE,NONE,SINGLE,SLASH,X
        When save to odt,close and reopen to check the strikethrough setting
        When save to doc,close and reopen to check the strikethrough setting
        When close AOO
        Then close successfully

# Source: AOOTest-176_PureText-Spacing.html
    Scenario: AOOTest-176 PureText-Spacing
        Given new a writer document
        When input some text,and set spacing as condensed between text
        When repeat step 2 for 2 times,and set spacing with expanded,normal
        When save to odt,close and reopen to check the spacing setting
        When save to doc,close and reopen to check the spacing setting
        When close AOO
        Then close successfully

# Source: AOOTest-179_PureText-Underline.html
    Scenario: AOOTest-179 PureText-Underline
        Given new a writer document
        When input some text,and set underline with the line style_DOUBLE,and line color
        When repeat step 2 for 18 times,and set line style WAVE,SMALLWAVE,SINGLE,NONE,LONGDASH,DOUBLEWAVE,
        When save to odt,close and reopen to check the underline setting
        When save to doc,close and reopen to check the underline setting
        When close AOO
        Then close successfully
