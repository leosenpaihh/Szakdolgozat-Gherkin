# Csoport: 196
# Feltetel: hasonlo_utasitassal_r2
# AI: GEMINI
# Teszt: AOOTest-103_Table-Table_Content_Vertical_Alignment.html
# Teszt: AOOTest-94_Table-Background_Graphic.html

Feature: Table Formatting Operations

Background:
Given Open AOO

Scenario Outline: Test table content vertical alignment
Given New a text document
When I insert a table and set table content vertical alignment as <alignment>
And save to <format>, close and reopen to check the table content vertical alignment
Then the table vertical alignment should be preserved
And close AOO

Examples:
| alignment | format |
| bottom    | odt    |
| center    | odt    |
| top       | odt    |
| bottom    | doc    |
| center    | doc    |
| top       | doc    |

Scenario Outline: Test table background with graphic
Given New a writer document
When I insert a table and set a table background with graphic at location <location>
And save to odt, close and reopen to check the table background graphic
Then the table background graphic setting should be same as <location>
And close AOO

Examples:
| location            |
| position_left_bottom|
| position_left_middle|
| position_left_top   |
| position_middle_middle|
| position_middle_top |
| position_middle_bottom|
| position_right_top  |
| position_right_middle|
| position_right_bottom|
| area                |
| title               |
