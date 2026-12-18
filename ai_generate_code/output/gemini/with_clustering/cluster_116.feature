# Cluster: 116
# AI: GEMINI
# Tesztesetek száma: 2

Feature: Table formatting in AOO Writer

Background:
Given AOO is open
And a new writer document is created

Scenario Outline: Set table alignment and spacing
When I insert a table
And I set the table alignment as <alignment>
And I set the table spacing as <spacing>
And I save the document to odt
And I close and reopen the document
Then the table alignment and spacing should match the settings

Examples:
| alignment | spacing |
| manual | left, right, below, above |
| automatic | center, left, right, from left |

Scenario Outline: Set table shadow
When I insert a table
And I set the table shadow with width, color, and location <location>
And I save the document to odt
And I close and reopen the document
Then the table shadow settings should match the saved settings

Examples:
| location |
| bottom right |
| bottom left |
| top right |
| top left |
| none |