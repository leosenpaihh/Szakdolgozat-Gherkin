# Csoport: 19
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-96_Table-RepeatHeading.html
# Teszt: AOOTest-167_PureText-FontName.html
# Teszt: AOOTest-102_Table-TableName.html

Feature: AOO Table and Font Formatting

Background:
Given Open AOO

Scenario: AOOTest-96 Table Repeat Heading
Given New a writer document
When insert a table,and set table first row as repeading heading
And save to odt,close and reopen to check the table heading
Then the table first row is repeat heading as step2
And close AOO

Scenario: AOOTest-167 Pure Text Font Name
Given new a text document
When input some text,select some and set font name as Times New Roman
And repeat step 2 for 18 times,and set fontname as Arial Black,Aharoni,Agency FB,Algerian,Andalus,Bodoni MT Black,BatangChe,Britannic Bold,Cooper Black,DaunPenh,Estrangelo Edessa,Wingdings,Rage Italic,Symbol,Tw Cen MT Condensed Extra Bold,Vivaldi,SimSun,Lucida Bright
And save to odt,close and reopen to check the fontname of text
Then same with setting in step2&3
And save to doc,close and reopen to check the fontname
Then same with setting in step2&3
And close AOO

Scenario Outline: AOOTest-102 Table Name
Given New a text document
When insert a table and set table name
And <action>
Then table name is same with step 2 setting
And close AOO

Examples:
| action |
| save to odt,close and reopen to check the table name |
| save to doc,close and reopen to check the table name |
