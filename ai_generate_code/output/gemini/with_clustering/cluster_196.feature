# Cluster: 196
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Table formatting in AOO Writer

Background:
Given AOO is open

Scenario Outline: Set table content vertical alignment
Given a new text document
When I insert a table and set content vertical alignment as <alignment>
And I save to <format>, close and reopen the document
Then the table content vertical alignment should be <alignment>

Examples:
| alignment | format |
| bottom    | odt    |
| center    | odt    |
| top       | odt    |
| bottom    | doc    |
| center    | doc    |
| top       | doc    |

Scenario Outline: Set table background with graphic
Given a new text document
When I insert a table and set background graphic location as <location>
And I save to odt, close and reopen the document
Then the table background graphic setting should be <location>
And I close AOO

Examples:
| location              |
| position_left_bottom  |
| position_left_middle  |
| position_left_top     |
| position_middle_middle|
| position_middle_top   |
| position_middle_bottom|
| position_right_top    |
| position_right_middle |
| position_right_bottom |
| area                  |
| title                 |