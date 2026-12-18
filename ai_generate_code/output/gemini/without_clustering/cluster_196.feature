# Cluster: 196
# AI: GEMINI
# Tesztesetek száma: 2

# Source: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
Feature: Table content vertical alignment

Background:
Given Open Aoo
And New a text document

Scenario Outline: Verify table content vertical alignment for different formats
Given insert a table and set table content vertical alignment as <alignment>
When save to <format>, close and reopen to check the table content vertical alignment
Then the table vertical alignment should be <alignment>

Examples:
| alignment | format |
| bottom    | odt    |
| center    | odt    |
| top       | odt    |
| bottom    | doc    |
| center    | doc    |
| top       | doc    |

Scenario: Close AOO
Then close AOO

# Source: AOOTest-94_Table-Background_Graphic.html
Feature: AOOTest-94_Table-Background_Graphic

Background:
Given Open AOO

Scenario: test setting table background with graphic
Given New a writer document
Then new successfully
When Insert a table,ans set a table background with graphic,and set graphic location type as position_left bottom
Then setting successfully
When repeat step 2 for 10 times and change graphic location as position_left middle,position_let top,position_middle middle,position_middle top,position_middle bottom,position_right top,position_right middle,position_right bottom,area,title every time.
Then setting successfully
When save to odt,close and reopen to check the 11 tables background graphic setting
Then the tables background graphic setting is same with step 3
And close AOO
Then close successfully

