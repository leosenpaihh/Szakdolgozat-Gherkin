# Cluster: 9
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 8

Feature: Cluster 9

# Source: AOOTest-106_PureText-Blink.html
    Scenario: AOOTest-106 PureText-Blink
        Given new a writer document
        Then new successfully
        When insert some text and set blink effect fot text
        Then setting successfully
        When save to odt,close and reopen to check to text blink effect
        Then same with step 2
        When save to doc,close and reopen to check text blink effect
        Then same with step 2
        When close AOO
        Then close successfully

# Source: AOOTest-170_PureText-Outline_Effect.html
    Scenario: AOOTest-170 PureText-Outline Effect
        Given new a writer document
        Then new successfully
        When iinput some text and set outline effect
        Then seting successfully
        When save to odt,close and reopen to check the text outline effect
        Then same with setting in step 2
        When save to doc,close and reopen to check the text outline effect
        Then same with setting in step 2
        When close AOO
        Then close successfully

# Source: AOOTest-109_PureText-Emphasis.html
    Scenario: AOOTest-109 PureText-Emphasis
        Given new a text document
        Then new successfully
        When insert some text and set emphasis effect as ACCENT_ABOVE
        Then setting successfully
        When repeat step 2 for 8 times,and set emphasis effect as ACCENT_BELOW,CIRCLE_ABOVE,CIRCLE_BELOW,DISK_ABOVE,
        Then setting successfully
        When save to odt,close and reopen to check the emphasis effect
        Then same with setting in step 2&3
        When save to doc,close and reopen to check the emphasis effect
        Then same with setting in step 2&3
        When close AOO

# Source: AOOTest-168_PureText-Hidden.html
    Scenario: AOOTest-168 PureText-Hidden
        Given new a writer document
        Then new successfully
        When input some text,and set hidden effect for the text
        Then setting successfully
        When save do odt,close and reopen to check the hidden effect
        Then same with setting in step 2
        When save to doc,close and reopen to check the hidden effect
        Then same with setting in step 2
        When close AOO
        Then close successfully

# Source: AOOTest-171_PureText-Position.html
    Scenario: AOOTest-171 PureText-Position
        Given new a writer document
        Then new successfully
        When input some text,and set position as superscript
        Then setting successfully
        When repeat step 2 for 2 times,and setting pure text position as subscript,normal
        Then setting successfully
        When save to odt,close and reopen to check the pute text position
        Then same with setting in step 2&3
        When save to doc,close and reopen to check the pure text position
        Then same with setting in step 2&3
        When close AOO
        Then close successfully

# Source: AOOTest-172_PureText-Relief_Effect.html
    Scenario: AOOTest-172 PureText-Relief Effect
        Given new a writer document
        Then new successfully
        When input some text,and set relief effect
        Then setting successfully
        When save to odt,close and reopen to check the pure text relief effect
        Then same with setting in step 2
        When save to doc,close and reopen to check the pure text relief effect
        Then same with setting in step 2
        When close AOO
        Then close successully

# Source: AOOTest-174_PureText-Shadow.html
    Scenario: AOOTest-174 PureText-Shadow
        Given new a writer document
        Then new successfully
        When input some text,and set shadow
        Then setting successfully
        When save to odt,close and reopen to check the shadow setting
        Then same with setting in step2
        When save to doc,close and reopen to check the shadow setting
        Then same with setting in step 2
        When close AOO
        Then close successfully

# Source: AOOTest-175_PureText-Font_Size.html
    Scenario: AOOTest-175 PureText-Font Size
        Given new a writer document
        Then new successfully
        When input some text,and set font size for the text
        Then setting successfully
        When save to odt,close and reopen to check the font size
        Then same with setting in step 2
        When save to doc,close and reopen to check the font size
        Then same with setting in step 2
        When close AOO
        Then close successfully
