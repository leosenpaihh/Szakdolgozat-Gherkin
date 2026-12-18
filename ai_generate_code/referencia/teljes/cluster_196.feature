# Cluster: 196
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 2

Feature: Cluster 196

# Source: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
    Scenario: AOOTest-103 Table-Table Content Vertical Alignment
        Given New a text document
        Then new succesfully
        When insert a table and set table content vertical alignment as bottom
        Then setting sussessfully
        When repeat step 2 for 2 times,and set table content vertical alignment as center,top
        Then setting successfully
        When save to odt,close and reopen to check the table vertical alignment
        Then same with step2&3
        When save to doc,close and reopen to check the table vertical alignment
        Then same with step 2&3
        When close AOO
        Then close successfully

# Source: AOOTest-94_Table-Background_Graphic.html
    Scenario: AOOTest-94 Table-Background Graphic
        Given New a writer document
        Then new successfully
        When Insert a table,ans set a table background with graphic,and set graphic location type as position_left bottom
        Then setting successfully
        When repeat step 2 for 10 times and change graphic location as position_left middle,position_let top,position_middle middle,position_middle top,position_middle bottom,position_right top,position_right middle,position_right bottom,area,title every time.
        Then setting successfully
        When save to odt,close and reopen to check the 11 tables background graphic setting
        Then the tables background graphic setting is same with step 3
        When close AOO
        Then close successfully
