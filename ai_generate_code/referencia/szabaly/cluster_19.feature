# Cluster: 19
# Referencia: szabalyalapu
# Tesztesetek száma: 3

Feature: Cluster 19

# Source: AOOTest-96_Table-RepeatHeading.html
    Scenario: AOOTest-96 Table-RepeatHeading
        Given New a writer document
        When insert a table,and set table first row as repeading heading
        When save to odt,close and reopen to check the table heading
        When close AOO
        Then close successfully

# Source: AOOTest-167_PureText-FontName.html
    Scenario: AOOTest-167 PureText-FontName
        Given new a text document
        When input some text,select some and set font name as Times New Roman
        When repeat step 2 for 18 times,and set fontname as Arial Black,Aharoni,Agency FB,Algerian,Andalus,Bodoni MT Black,BatangChe,Britannic Bold,Cooper Black,DaunPenh,Estrangelo Edessa,Wingdings,Rage Italic,Symbol,Tw Cen MT Condensed Extra Bold,Vivaldi,SimSun,Lucida Bright
        When save to odt,close and reopen to check the fontname of text
        When save to doc,close and reopen to check the fontname
        When close AOO
        Then close siccessfully

# Source: AOOTest-102_Table-TableName.html
    Scenario: AOOTest-102 Table-TableName
        Given New a text document
        When insert a table and set table name
        When save to odt,close and reopen to check the table name
        When save to doc,close and reopen to check the table name
        When close AOO
        Then close successfully
