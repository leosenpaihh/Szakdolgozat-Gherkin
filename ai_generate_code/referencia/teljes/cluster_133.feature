# Cluster: 133
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 133

# Source: AOOTest-107_PureText-Character_Color.html
    Scenario: AOOTest-107 PureText-Character Color
        Given new a writer document
        Then new successfuly
        When insert some text and set character color
        Then setting successfully
        When save to odt,close and reopen to check the character color
        Then same with step2
        When save to doc,close and reopen to check the character color
        Then same with step 2
        When close AOO
        Then close successfully

# Source: AOOTest-105_PureText-Bakground_color.html
    Scenario: AOOTest-105 PureText-Bakground color
        Given new a writer document
        Then new successfully
        When insert some text and set background color
        Then setting successfully
        When save to odt,close and reopen to check the text background color
        Then same with step 2
        When save to doc,close and reopen to check the text background color
        Then same with step 2
        When close AOO
        Then close successfully
