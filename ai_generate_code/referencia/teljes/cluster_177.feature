# Cluster: 177
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 1

Feature: Cluster 177

# Source: AOOTest-108_PureText-Change_Case.html
    Scenario: AOOTest-108 PureText-Change Case
        Given new a writer document
        Then new successfully
        When insert some text and set changecase as "capital every word"
        Then setting successfully
        When repeat step 2 for 4 times,and set change case as lower case,upper case,smallcaps case,no case
        Then setting successfully
        When save to odt,close and reopen to check the text change case
        Then same with step 2 &3
        When save to doc,close and reopen to check the text change case
        Then same with step 2&3
        When close AOO
        Then close successfully
