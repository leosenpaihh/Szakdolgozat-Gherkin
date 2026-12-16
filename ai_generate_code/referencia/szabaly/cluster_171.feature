# Cluster: 171
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 171

# Source: AOOTest-93_Table-Background_color.html
    Scenario: AOOTest-93 Table-Background color
        Given New a writer document
        When Insert a table,and set table background color
        When save to odt,close and reopen,check the table background
        When Close AOO
        Then Close successfully

# Source: AOOTest-92_Table-Row_Height.html
    Scenario: AOOTest-92 Table-Row Height
        Given New a writer document
        When Insert a table
        When set table first row height,and check off autoheight
        When save to odt,close and reopen the odt document
        When check the table first row height setting
        When close AOO
        Then close successfully

# Source: AOOTest-95_Table-Border.html
    Scenario: AOOTest-95 Table-Border
        Given New a writer document
        When insert table,and set table border topline,bottomlin,leftline,rightline,horizontalline,verticalline,include line color,line style
        When sava to odt,close and reopen to check the table border setting
        When close AOO
        Then close successfully
