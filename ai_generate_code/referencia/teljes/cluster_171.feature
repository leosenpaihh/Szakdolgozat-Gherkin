# Cluster: 171
# Referencia: teljes (minden elvart eredmeny)
# Tesztesetek száma: 3

Feature: Cluster 171

# Source: AOOTest-93_Table-Background_color.html
    Scenario: AOOTest-93 Table-Background color
        Given New a writer document
        Then New successfully
        When Insert a table,and set table background color
        Then table background color is setting successfully
        When save to odt,close and reopen,check the table background
        Then the table backcolor is same with step2
        When Close AOO
        Then Close successfully

# Source: AOOTest-92_Table-Row_Height.html
    Scenario: AOOTest-92 Table-Row Height
        Given New a writer document
        Then a text document is newed successfully
        When Insert a table
        Then Inserted successfully
        When set table first row height,and check off autoheight
        Then setting successfully
        When save to odt,close and reopen the odt document
        Then can save,close and reopen
        When check the table first row height setting
        Then the table row height is same with step 2 setting,and autoheight is not checked.
        When close AOO
        Then close successfully

# Source: AOOTest-95_Table-Border.html
    Scenario: AOOTest-95 Table-Border
        Given New a writer document
        Then New successfully
        When insert table,and set table border topline,bottomlin,leftline,rightline,horizontalline,verticalline,include line color,line style
        Then setting successfully
        When sava to odt,close and reopen to check the table border setting
        Then the table border setting is same with step2 setting
        When close AOO
        Then close successfully
