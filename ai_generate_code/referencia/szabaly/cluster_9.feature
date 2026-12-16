# Cluster: 9
# Referencia: szabalyalapu
# Tesztesetek száma: 8

Feature: Cluster 9

# Source: AOOTest-106_PureText-Blink.html
    Scenario: AOOTest-106 PureText-Blink
        Given new a writer document
        When insert some text and set blink effect fot text
        When save to odt,close and reopen to check to text blink effect
        When save to doc,close and reopen to check text blink effect
        When close AOO
        Then close successfully

# Source: AOOTest-170_PureText-Outline_Effect.html
    Scenario: AOOTest-170 PureText-Outline Effect
        Given new a writer document
        When iinput some text and set outline effect
        When save to odt,close and reopen to check the text outline effect
        When save to doc,close and reopen to check the text outline effect
        When close AOO
        Then close successfully

# Source: AOOTest-109_PureText-Emphasis.html
    Scenario: AOOTest-109 PureText-Emphasis
        Given new a text document
        When insert some text and set emphasis effect as ACCENT_ABOVE
        When repeat step 2 for 8 times,and set emphasis effect as ACCENT_BELOW,CIRCLE_ABOVE,CIRCLE_BELOW,DISK_ABOVE,
        When save to odt,close and reopen to check the emphasis effect
        When save to doc,close and reopen to check the emphasis effect
        When close AOO
        Then the step should succeed

# Source: AOOTest-168_PureText-Hidden.html
    Scenario: AOOTest-168 PureText-Hidden
        Given new a writer document
        When input some text,and set hidden effect for the text
        When save do odt,close and reopen to check the hidden effect
        When save to doc,close and reopen to check the hidden effect
        When close AOO
        Then close successfully

# Source: AOOTest-171_PureText-Position.html
    Scenario: AOOTest-171 PureText-Position
        Given new a writer document
        When input some text,and set position as superscript
        When repeat step 2 for 2 times,and setting pure text position as subscript,normal
        When save to odt,close and reopen to check the pute text position
        When save to doc,close and reopen to check the pure text position
        When close AOO
        Then close successfully

# Source: AOOTest-172_PureText-Relief_Effect.html
    Scenario: AOOTest-172 PureText-Relief Effect
        Given new a writer document
        When input some text,and set relief effect
        When save to odt,close and reopen to check the pure text relief effect
        When save to doc,close and reopen to check the pure text relief effect
        When close AOO
        Then close successully

# Source: AOOTest-174_PureText-Shadow.html
    Scenario: AOOTest-174 PureText-Shadow
        Given new a writer document
        When input some text,and set shadow
        When save to odt,close and reopen to check the shadow setting
        When save to doc,close and reopen to check the shadow setting
        When close AOO
        Then close successfully

# Source: AOOTest-175_PureText-Font_Size.html
    Scenario: AOOTest-175 PureText-Font Size
        Given new a writer document
        When input some text,and set font size for the text
        When save to odt,close and reopen to check the font size
        When save to doc,close and reopen to check the font size
        When close AOO
        Then close successfully
