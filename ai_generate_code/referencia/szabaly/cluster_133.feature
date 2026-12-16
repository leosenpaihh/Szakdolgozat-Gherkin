# Cluster: 133
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 133

# Source: AOOTest-107_PureText-Character_Color.html
    Scenario: AOOTest-107 PureText-Character Color
        Given new a writer document
        When insert some text and set character color
        When save to odt,close and reopen to check the character color
        When save to doc,close and reopen to check the character color
        When close AOO
        Then close successfully

# Source: AOOTest-105_PureText-Bakground_color.html
    Scenario: AOOTest-105 PureText-Bakground color
        Given new a writer document
        When insert some text and set background color
        When save to odt,close and reopen to check the text background color
        When save to doc,close and reopen to check the text background color
        When close AOO
        Then close successfully
