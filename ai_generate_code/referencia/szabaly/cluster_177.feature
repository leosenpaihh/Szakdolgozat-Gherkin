# Cluster: 177
# Referencia: szabalyalapu
# Tesztesetek száma: 1

Feature: Cluster 177

# Source: AOOTest-108_PureText-Change_Case.html
    Scenario: AOOTest-108 PureText-Change Case
        Given new a writer document
        When insert some text and set changecase as "capital every word"
        When repeat step 2 for 4 times,and set change case as lower case,upper case,smallcaps case,no case
        When save to odt,close and reopen to check the text change case
        When save to doc,close and reopen to check the text change case
        When close AOO
        Then close successfully
