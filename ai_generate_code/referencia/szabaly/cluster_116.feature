# Cluster: 116
# Referencia: szabalyalapu
# Tesztesetek száma: 2

Feature: Cluster 116

# Source: AOOTest-98_Table-Alignment_and_Margin_with_Page.html
    Scenario: AOOTest-98 Table-Alignment and Margin with Page
        Given New a writer document
        When insert a table,and set table alignment as manual,table left,right.,below.,above spacing to page(if can)
        When repeat step 2 for 5 times,and set table alignment as automatic,center,left,right,from left
        When save to odt,close and reopen to check the table alignment and spacing to margin
        When close AOO
        Then close successfully

# Source: AOOTest-97_Table-Shadow.html
    Scenario: AOOTest-97 Table-Shadow
        Given New a writer document
        When insert a table and set table shadow ,include shadow width,shadow color,shadow location_bottom right
        When repeat step 2 for 4 times,and set shadow location as bottom left,top right,top left,none
        When save to odt,close and reopen to check the tables shadow settging
        When close AOO
        Then close successfully
